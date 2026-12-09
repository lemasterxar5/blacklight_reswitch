#!/usr/bin/env python3
"""prototype-nx (2026-11-27): the render-state and sampler-state getters and setters from the game's own state tables.

D3D fills the device's m_SetRenderStateCall / m_GetRenderStateCall (and the sampler pair) from two static tables of
12-byte entries (getter, setter, default value); Renut reads the same tables (d3d_native_state.cpp kRenderStateTable /
kSamplerStateTable, TableWord). Each state hook names its index in its handler (SetRenderStateHook<10> is
D3DRS_ZENABLE, 40 / 4), so the table gives every state hook's function exactly: no signature, order or name involved.
The tiny getters (`lwz r3,N(r3); blr`) match another state's getter whenever a field moved between XDKs
(docs/xdk-notes.md), which is why the signature tables alone cannot place them.

Prototype (XDK 2.0.7978): render states at 0x82D3F128 (101 entries; index 10's setter is SetRenderState_ZEnable
sub_82A6AFA0, the entries before it the common unsupported-state stubs), sampler states right after at 0x82D3F5E8.

  python tools/state_table_map.py [--render 0x82D3F128] [--sampler 0x82D3F5E8] [--out out/hooks7978/state_table.txt]
Output lines: NAME ADDR evidence (the remap reads them, ahead of every other source).
"""
import argparse
import glob
import os
import re
import struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
HOOKS = os.path.join(ROOT, 'app', 'src', 'renut_engine', 'gpu', 'd3d', 'hooks')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--image', default=os.path.join(ROOT, 'out', 'renut_image.bin'))
    ap.add_argument('--render', default='0x82D3F128')
    ap.add_argument('--sampler', default='0x82D3F5E8')
    ap.add_argument('--out', default=os.path.join(ROOT, 'out', 'hooks7978', 'state_table.txt'))
    a = ap.parse_args()
    data = open(a.image, 'rb').read()
    base = 0x82000000

    def word(addr):
        return struct.unpack_from('>I', data, addr - base)[0]

    tables = {'Render': (int(a.render, 0), 101), 'Sampler': (int(a.sampler, 0), 20)}
    lines, seen = [], set()
    pat = re.compile(r'(Set|Get)(Render|Sampler)StateHook<\s*(\d+)\s*>\s*\);\s*//\s*([A-Za-z0-9_]+)')
    for path in sorted(glob.glob(os.path.join(HOOKS, '*.cpp'))):
        for line in open(path, encoding='utf-8', errors='ignore'):
            m = pat.search(line)
            if not m:
                continue
            kind, which, idx, name = m.group(1), m.group(2), int(m.group(3)), m.group(4)
            start, count = tables[which]
            if idx >= count or name in seen:
                continue
            seen.add(name)
            entry = start + idx * 12
            addr = word(entry + (4 if kind == 'Set' else 0))
            lines.append(f'{name} {addr:08X} {which.lower()} state table {start:08X} index {idx} '
                         f'({"setter" if kind == "Set" else "getter"}, entry {entry:08X})')
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    open(a.out, 'w').write('\n'.join(lines) + '\n')
    print(f'state_table_map: {len(lines)} state hooks')


if __name__ == '__main__':
    main()
