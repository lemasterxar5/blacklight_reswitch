#!/usr/bin/env python3
"""prototype-nx (2026-11-27): puts the device offsets katamari-nx moved (`katamari-nx: X->Y` notes) back to N&B's X.

Prototype's CDevice (XDK 2.0.7978) has N&B's layout, not Katamari's, everywhere it was measured except the ring
block 0x3460-0x3474 (docs/prototype-notes.md, "Hooks D3D a XDK 2.0.7978"): the Set* writers, the render / sampler
state setters the state tables name, CreateDevice's init chain (perf frequency stfs 21588, the -1 words 21560, the
second critical section addi 14972, behaviour flags 23980), the display mode 0x34E8 (sub_82A82240). Katamari's value
inside the ring block stays.

For each line holding such a note, the literal Y in the code part (before its first //) becomes X, written the way Y
was (hex or decimal), and the note gets `; prototype-nx: N&B's`. A note whose Y is not a literal in the code (the code
names a constant) is left alone. Addresses (>= 0x80000000) are skipped: they are found one by one.

  python tools/revert_katamari_offsets.py [--dry-run] FILE...
"""
import argparse
import re

RING = (0x3460, 0x3474)
NOTE = re.compile(r'(0x[0-9A-Fa-f]+|\d+)->(0x[0-9A-Fa-f]+|\d+)')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    ap.add_argument('files', nargs='+')
    a = ap.parse_args()
    total = 0
    for path in a.files:
        lines = open(path, encoding='utf-8').read().split('\n')
        changed = 0
        for i, line in enumerate(lines):
            if 'katamari-nx:' not in line or 'prototype-nx' in line:
                continue
            cut = line.find('//')
            code, comment = line[:cut], line[cut:]
            note = line.split('katamari-nx:', 1)[1]
            new_code = code
            for m in NOTE.finditer(note):
                x, y = m.group(1), m.group(2)
                xv, yv = int(x, 0), int(y, 0)
                if xv >= 0x80000000 or RING[0] <= yv <= RING[1]:
                    continue
                lit = re.compile(r'(?<![0-9A-Za-z_])' + re.escape(y) + r'(?![0-9A-Za-z_])', re.I)
                if not lit.search(new_code):
                    continue
                rep = (f'0x{xv:X}' if y.lower().startswith('0x') else str(xv))
                new_code = lit.sub(rep, new_code, count=1)
            if new_code != code:
                lines[i] = new_code + comment + '; prototype-nx: N&B\'s'
                changed += 1
                if a.dry_run:
                    print(f'{path}:{i + 1}: {lines[i].strip()[:150]}')
        total += changed
        if changed and not a.dry_run:
            with open(path, 'w', encoding='utf-8', newline='') as f:
                f.write('\n'.join(lines))
        print(f'{path}: {changed} lines')
    print(f'revert_katamari_offsets: {total} lines')


if __name__ == '__main__':
    main()
