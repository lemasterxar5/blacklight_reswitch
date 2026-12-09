#!/usr/bin/env python3
"""prototype-nx (2026-11-28): the localized copies' scalar vpkd3d128 type-2 packs as one exact NEON call.

The generator writes `vpkd3d128 vD,vS,2,1,K` (one 2:10:10:10 word into lane K) as ten statements: a clamp of each
lane with branches, its low bits masked and shifted, the word or-ed together in vTemp.u32[0] and stored into lane K.
This rewrites exactly that block in app/generated/hot/n_*.h into

    vTemp.u32[0] = prototype::pack::Pack2101010(<source>.f32);
    <dest>.u32[K] = vTemp.u32[0];

(app/src/cpu/hot/prototype_pack.h: the same compares, the same selects, the same bits). The source is read whole
before the destination lane is written, as in the scalar form. The scratch `temp` the scalar form leaves holding lane
0's clamp is not set: every generated statement writes temp before it reads it.

  python tools/pack2101010_neon.py [--hot app/generated/hot] [--check]
Run after tools/localize_native.py (post_codegen.py). Idempotent. --check: exit 1 if a scalar block is left.
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

V = r'(l_v\d+|ctx\.v\d+)'
LANE10 = (r'\ttemp\.f32 = {s}\.f32\[{i}\] < kPack2101010_Min10 \? kPack2101010_Min10 : \({s}\.f32\[{i}\] > '
          r'kPack2101010_Max10 \? kPack2101010_Max10 : {s}\.f32\[{i}\]\);\n')
BLOCK = re.compile(
    r'\tvTemp\.u32\[0\] = 0;\n'
    r'\ttemp\.f32 = (?P<s>' + V + r')\.f32\[3\] < kPack2101010_Min10 \? kPack2101010_Min10 : \((?P=s)\.f32\[3\] > '
    r'kPack2101010_Max10 \? kPack2101010_Max10 : (?P=s)\.f32\[3\]\);\n'
    r'\tvTemp\.u32\[0\] = temp\.u32 & 0x3FF;\n'
    + LANE10.format(s='(?P=s)', i=2) +
    r'\tvTemp\.u32\[0\] \|= \(temp\.u32 & 0x3FF\) << 10;\n'
    + LANE10.format(s='(?P=s)', i=1) +
    r'\tvTemp\.u32\[0\] \|= \(temp\.u32 & 0x3FF\) << 20;\n'
    r'\ttemp\.f32 = (?P=s)\.f32\[0\] < kPack2101010_Min2 \? kPack2101010_Min2 : \((?P=s)\.f32\[0\] > '
    r'kPack2101010_Max2 \? kPack2101010_Max2 : (?P=s)\.f32\[0\]\);\n'
    r'\tvTemp\.u32\[0\] \|= \(temp\.u32 & 0x3\) << 30;\n'
    r'\t(?P<d>' + V + r')\.u32\[(?P<k>[0-3])\] = vTemp\.u32\[0\];\n')
INCLUDE = '#include "cpu/hot/prototype_pack.h"\n'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--hot', default=os.path.join(ROOT, 'app', 'generated', 'hot'))
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    total = left = files = 0
    for path in sorted(glob.glob(os.path.join(a.hot, 'n_*.h'))):
        text = open(path, encoding='utf-8').read()
        new, n = BLOCK.subn(lambda m: '\tvTemp.u32[0] = prototype::pack::Pack2101010(%s.f32);\n\t%s.u32[%s] = '
                            'vTemp.u32[0];\n' % (m.group('s'), m.group('d'), m.group('k')), text)
        left += new.count('kPack2101010_Min10')
        if n and not a.check:  # prototype_pack.h comes in through cpu/hot/banjo_hand_natives.h
            open(path, 'w', encoding='utf-8', newline='\n').write(new)
            files += 1
        total += n
    print(f'pack2101010_neon: {total} packs rewritten in {files} copies; {left} scalar pack lines left')
    if a.check and (total or left):
        sys.exit(1)


if __name__ == '__main__':
    main()
