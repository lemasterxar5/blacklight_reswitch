#!/usr/bin/env python3
"""prototype-nx (2026-11-27): moves Renut's Direct3D hooks (app/src/renut_engine/gpu/d3d/hooks) from Katamari's
addresses (XDK 2.0.5632) to Prototype's (XDK 2.0.7978), the way katamari-nx's renut_hook_remap_katamari.py moved N&B's.

The map is out/hooks7978's evidence (docs/prototype-notes.md, "Hooks D3D a XDK 2.0.7978"):
  - candidates.txt  `NAME ADDR anchor|agree|...`: xdk_sigmatch.py's unique finds the 6534 and 5632 tables agree on, and
                    hook_order_align.py's leads both tables agree on, each checked by hook_handler_args.py;
                    lines tagged disputed* are left out;
  - fixes           the four render-state getters settled by the field their setter writes (below);
  - manual.txt      `[PROBABLE ]NAME ADDR evidence`: the large functions placed by structure (imports, PM4 packets, the
                    device fields they write, call relations); REJECTED lines and '#' lines are left out.
A bound hook whose name has an address gets it, with `prototype-nx: <evidence>` in its comment. A bound hook with no
address becomes BANJO_RENUT_UNHOOKED_HOOK (its handler compiles, nothing is registered), so no Katamari address stays
bound to an unrelated Prototype function. An UNHOOKED line whose name has an address is bound.
Stops (nothing written) if two names get one address.

  python tools/renut_hook_remap_prototype.py [--dry-run]
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
HOOKS = os.path.join(ROOT, 'app', 'src', 'renut_engine', 'gpu', 'd3d', 'hooks')
EVID = os.path.join(ROOT, 'out', 'hooks7978')

FIXES = {  # getter -> address, by the field its setter writes (tools/ppc_dis.py; docs/prototype-notes.md); the state
           # tables (state_table.txt, read last) give the same four
    'D3DDevice_GetRenderState_ZEnable': ('82A6AFD8', 'reads 11884, the field SetRenderState_ZEnable writes'),
    'D3DDevice_GetRenderState_StencilEnable': ('82A6B080', 'reads 11888, the field SetRenderState_StencilEnable writes'),
    'D3DDevice_GetRenderState_PointSpriteEnable': ('82A6B5F8', 'reads 11876, the field its setter writes'),
    'D3DDevice_GetRenderState_ColorWriteEnable3': ('82A6B5B8', 'reads 11872, the field its setter writes'),
}
RAW_NAMES = {'sub_824EFBC8': 'D3DDevice_BeginTiling', 'sub_824F0150': 'D3DDevice_EndTiling'}

LINE = re.compile(r'^(\s*)BANJO_RENUT_(UNHOOKED_)?HOOK(_SHARED)?\((sub_\w+),\s*([^;]+?)\);(\s*//\s*([A-Za-z0-9_]+).*)?$')
RAW = re.compile(r'^(\s*)BANJO_RENUT_(UNHOOKED_)?HOOK_RAW\((sub_\w+)\)(.*)$')


def load_map():
    m = {}
    for line in open(os.path.join(EVID, 'candidates.txt')):
        p = line.split()
        if len(p) >= 3 and not p[2].startswith('disputed'):
            how = {'anchor': 'xdk_sigmatch.py unique in the 6534 and 5632 tables',
                   'agree': 'hook_order_align.py, both tables agree'}.get(p[2], p[2])
            m[p[0]] = (p[1].upper(), how + '; argument registers checked (hook_handler_args.py)')
    m.update(FIXES)
    for line in open(os.path.join(EVID, 'manual.txt')):
        line = line.strip()
        if not line or line.startswith('#') or line.startswith('REJECTED'):
            continue
        probable = line.startswith('PROBABLE ')
        if probable:
            line = line[len('PROBABLE '):]
        name, addr, *rest = line.split(None, 2)
        m[name] = (addr.upper(), ('probable: ' if probable else '') + (rest[0] if rest else 'by structure'))
    # Last, over every other source: the game's own render / sampler state tables (tools/state_table_map.py). They
    # moved 15 of the state hooks the signature tables had placed (the colour write, point and high-precision blend
    # cluster, whose fields XDK 2.0.7978 reorders) and placed 13 more.
    table = os.path.join(EVID, 'state_table.txt')
    if os.path.isfile(table):
        for line in open(table):
            p = line.split(None, 2)
            if len(p) == 3:
                m[p[0]] = (p[1].upper(), p[2].strip())
    return m


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    m = load_map()
    inv = {}
    for n, (ad, _) in m.items():
        inv.setdefault(ad, []).append(n)
    dups = {ad: ns for ad, ns in inv.items() if len(ns) > 1}
    used_names = set()
    changes = {}
    stats = {'bound': 0, 'unhooked': 0, 'raw bound': 0, 'raw unhooked': 0}
    for path in sorted(glob.glob(os.path.join(HOOKS, '*.cpp'))):
        out, changed = [], False
        for line in open(path, encoding='utf-8').read().split('\n'):
            r = LINE.match(line)
            if r and r.group(4) != 'subroutine':
                ind, unh, shared, sub, handler, tail, name = r.groups()
                if name and name in m and name in RAW_NAMES.values():
                    # BeginTiling / EndTiling: their raw hooks take the address (Prototype's registers are the raw
                    # form's, the stencil in r9 after the float Z); the plain handler's line stays unhooked.
                    new = (f'{ind}BANJO_RENUT_UNHOOKED_HOOK{shared or ""}({sub}, {handler});  // {name}  '
                           f'// prototype-nx: bound by its BANJO_RENUT_HOOK_RAW line instead')
                    if new != line:
                        out.append(new)
                        changed = True
                        continue
                elif name and name in m:
                    ad, ev = m[name]
                    used_names.add(name)
                    new = (f'{ind}BANJO_RENUT_HOOK(sub_{ad}, {handler});  // {name}  // prototype-nx: {ev} '
                           f'(was {sub})')
                    stats['bound'] += 1
                elif not unh:
                    new = (f'{ind}BANJO_RENUT_UNHOOKED_HOOK{shared or ""}({sub}, {handler});  // {name or "?"}  '
                           f'// prototype-nx: not placed at XDK 2.0.7978 yet (Katamari\'s {sub})')
                    stats['unhooked'] += 1
                else:
                    new = line
                if new != line:
                    out.append(new)
                    changed = True
                    continue
            rr = RAW.match(line)
            if rr:
                ind, unh, sub, rest = rr.groups()
                name = RAW_NAMES.get(sub)
                if name and name in m:
                    ad, _ = m[name]
                    used_names.add(name)
                    new = f'{ind}BANJO_RENUT_HOOK_RAW(sub_{ad}){rest}  // prototype-nx: {name}, was {sub}'
                    stats['raw bound'] += 1
                elif not unh:
                    new = (f'{ind}BANJO_RENUT_UNHOOKED_HOOK_RAW({sub}){rest}  // prototype-nx: {name or "?"} not '
                           f'placed at XDK 2.0.7978 yet')
                    stats['raw unhooked'] += 1
                else:
                    new = line
                if new != line:
                    out.append(new)
                    changed = True
                    continue
            out.append(line)
        if changed:
            changes[path] = '\n'.join(out)
    bound_dups = {ad: [n for n in ns if n in used_names] for ad, ns in dups.items()}
    bound_dups = {ad: ns for ad, ns in bound_dups.items() if len(ns) > 1}
    if bound_dups:
        for ad, ns in bound_dups.items():
            print(f'one address for two names: {ad} {ns}')
        sys.exit('renut_hook_remap_prototype: nothing written')
    unused = sorted(set(m) - used_names)
    print(f'renut_hook_remap_prototype: {stats}; map names with no hook line: {len(unused)}')
    for n in unused:
        print('  no hook line:', n)
    if not a.dry_run:
        for path, text in changes.items():
            with open(path, 'w', encoding='utf-8', newline='') as f:
                f.write(text)
        print(f'{len(changes)} files written')


if __name__ == '__main__':
    main()
