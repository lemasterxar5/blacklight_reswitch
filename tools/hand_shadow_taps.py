#!/usr/bin/env python3
"""prototype-nx (2026-11-29): writes tools/hand_shaders/<ps_HASH>.glsl for a translated pixel shader whose soft-shadow
footprint is a run of texture taps at `<centre> + (vec2(dx, dy) / <texel size>)`, each followed by its own branch for
the fetch conversion (Xenos formats: 24-bit float depth, signed). The hand version issues every tap first at the texel
size worked out once, then converts them under one uniform branch per (condition, conversion) group: the same values
(hs_conv1 is the translation's conversion; only .x of each tap is used, which is checked), but the fetches go out
together instead of one per branch. Everything else in the shader is kept. Compile-check with uam afterwards.
    python tools/hand_shadow_taps.py ps_0942FFAEAA06613D [--glsl out/deko3d_shaders/glsl_opt] [--note "..."]
"""
import argparse
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
HELPER = r'''// prototype-nx (2026-11-29): the translation's fetch conversion for one channel (24-bit float depth, signed), written once.
float hs_conv1(float v, bool f24, bool snorm)
{
    float c = clamp(v, 0.0, 1.0);
    bool a = c >= 0.3764705955982208251953125;
    bool b = c >= 0.752941191196441650390625;
    bool d = c >= 0.2509804069995880126953125;
    float s = dk_sel(a, (dk_sel(b, 0.0078125, 0.00390625)), (dk_sel(d, 0.001953125, 0.0009765625)));
    float m = ((c * 261120.0) * s) + (dk_sel(a, (dk_sel(b, (-1024.0), (-256.0))), (dk_sel(d, (-64.0), 0.0))));
    return dk_sel(f24, ((m + trunc(m * s)) * 0.000977517105638980865478515625), (dk_sel(snorm, ((v * 2.0) - 1.0), v)));
}

'''
TAP = re.compile(r'^    vec4 (_\d+) = texture\((dk_tex_b\d+), (_\d+) \+ \((vec2\([^)]*\)) / '
                 r'(vec2\(uvec2\(roundEven\(.*/ (_\d+)\)\)\))\)\);$')
DEF = re.compile(r'^    (uint|int|bool) (_\d+) = ')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('stem')
    ap.add_argument('--glsl', default=os.path.join(ROOT, 'out', 'deko3d_shaders', 'glsl_opt'))
    ap.add_argument('--note', default='')
    a = ap.parse_args()
    lines = open(os.path.join(a.glsl, a.stem + '.glsl'), encoding='utf-8').read().split('\n')
    tap_idx = [i for i, l in enumerate(lines) if TAP.match(l)]
    if len(tap_idx) < 4:
        sys.exit(f'{a.stem}: {len(tap_idx)} footprint taps, nothing to do')
    first = TAP.match(lines[tap_idx[0]])
    centre, size = first.group(3), first.group(5)
    taps, hoisted, after = [], [], []
    i = tap_idx[0]
    while i < len(lines) and TAP.match(lines[i]):
        m = TAP.match(lines[i])
        if m.group(3) != centre or m.group(5) != size:
            sys.exit(f'{a.stem}: tap at line {i + 1} has another centre or texel size')
        tv, tex, off = m.group(1), m.group(2), m.group(4)
        i += 1
        # the conversion's definitions (words, exponent), up to the condition variable
        while not re.match(r'^    bool _\d+;$', lines[i]):
            s = lines[i].strip()
            if s and not s.startswith('//'):
                if not DEF.match(lines[i]):
                    sys.exit(f'{a.stem}: unexpected statement at line {i + 1}: {s[:80]}')
                hoisted.append(lines[i])
            i += 1
        cv = re.match(r'^    bool (_\d+);$', lines[i]).group(1)
        blk = '\n'.join(lines[i:i + 12])
        mc = re.search(r'if \((.*)\)\n    \{\n        ' + cv + r' = (_\d+) != 0;\n    \}\n    else\n    \{\n        ' + cv
                       + r' = true;\n    \}\n    ' + cv + ' = ' + cv + r' && (.*);', blk)
        if not mc:
            sys.exit(f'{a.stem}: unexpected conversion condition at line {i + 1}')
        pre, ev, tail = mc.group(1), mc.group(2), mc.group(3)
        j = i + blk[:mc.end()].count('\n') + 1
        mo = re.match(r'^    vec4 (_\d+);$', lines[j])
        if not mo or lines[j + 1].strip() != 'SPIRV_CROSS_BRANCH':
            sys.exit(f'{a.stem}: no converted value after line {j}')
        ov = mo.group(1)
        k = j + 2
        depth, body = 0, []
        while True:
            l = lines[k]
            body.append(l)
            depth += l.count('{') - l.count('}')
            k += 1
            if depth == 0 and l.strip() == '}' and lines[k].strip() != 'else':
                break
        b = '\n'.join(body)
        md = re.search(r'dk_sel\(\(\((_\d+) & 1u\) != 0u\), .*?dk_sel\(\(\((_\d+) & 1u\) != 0u\), \(\((_\d+) \* 2\.0\)', b)
        if not md or not re.search(r'\* exp2\(float\(' + ev + r'\)\);', b) or (ov + ' = ' + tv + ';') not in b:
            sys.exit(f'{a.stem}: tap {tv}: conversion is not the single-channel form')
        rest = '\n'.join(lines[k:])
        if re.search(r'\b' + ov + r'\.[yzw]', rest) or re.search(r'\b' + ov + r'\b(?!\.x)', rest):
            sys.exit(f'{a.stem}: {ov} is used beyond .x')
        taps.append((tv, tex, off, ov, (pre, ev, tail, md.group(1), md.group(2))))
        i = k
        # statements between this tap and the next (vector assembly, unused words): kept, after the conversions
        while i < len(lines) and not TAP.match(lines[i]):
            l = lines[i]
            if re.match(r'^    (vec4|uint|int|bool|float) _\d+ = [^{]*;$|^    _\d+\.[xyzw] = [^{]*;$', l) and 'texture' not in l:
                after.append(l)
                i += 1
                continue
            break
    end = i
    need = set()
    for t in taps:
        need.update(re.findall(r'_\d+', ' '.join(t[4])))
    before = [l for l in after if DEF.match(l) and DEF.match(l).group(2) in need]
    after = [l for l in after if l not in before]
    out = ['    // ---- hand-written (prototype-nx 2026-11-29, tools/hand_shadow_taps.py): the soft-shadow footprint, '
           f'{len(taps)} taps at the texel', '    // size worked out once, issued together, then converted under one '
           'uniform branch per group (same values as the translation).',
           f'    vec2 hs_ts = {size};']
    for tv, tex, off, ov, g in taps:
        out.append(f'    vec4 {tv} = texture({tex}, {centre} + ({off} / hs_ts));')
    out += hoisted + before
    for tv, tex, off, ov, g in taps:
        out.append(f'    vec4 {ov} = {tv};')
    groups = {}
    for t in taps:
        groups.setdefault(t[4], []).append(t)
    for (pre, ev, tail, hi, lo), ts in groups.items():
        out += ['    SPIRV_CROSS_BRANCH', f'    if ((({pre}) ? ({ev} != 0) : true) && {tail})', '    {']
        for tv, tex, off, ov, g in ts:
            out.append(f'        {ov}.x = hs_conv1({tv}.x, (({hi} & 1u) != 0u), (({lo} & 1u) != 0u)) * exp2(float({ev}));')
        out.append('    }')
    out += after
    text = '\n'.join(lines[:tap_idx[0]] + out + lines[end:])
    mi = text.index('void main()')
    text = text[:mi] + HELPER + text[mi:]
    bar = '// ' + '=' * 117
    banner = f'{bar}\n// {a.stem}, hand-written shadow footprint (prototype-nx, 2026-11-29). {a.note}\n{bar}\n'
    text = text.replace('#version 460\n', '#version 460\n' + banner, 1)
    os.makedirs(os.path.join(ROOT, 'tools', 'hand_shaders'), exist_ok=True)
    dst = os.path.join(ROOT, 'tools', 'hand_shaders', a.stem + '.glsl')
    open(dst, 'w', encoding='utf-8', newline='\n').write(text)
    print(f'{a.stem}: {len(taps)} taps in {len(groups)} conversion group(s), {len(after)} statements kept after')


if __name__ == '__main__':
    main()
