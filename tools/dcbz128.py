#!/usr/bin/env python3
# prototype-nx (2026-11-28): a plain dcbz clears the whole 128-byte Xbox 360 cache line, as dcbz128 does (there is no
# short cache line; xenia-canary 72ce130). The code generation cleared 32 bytes aligned to 32, which left 96 bytes of
# old data in every line the game zeroes: Prototype's player, NPCs and vehicles fell through the ground. The SDK's
# builder is fixed (sdk/src/codegen/builders/system.cpp build_dcbz); this applies the same change to code generated
# before it, without a new code generation: in the lines after each "// dcbz " comment (not dcbz128), the address
# mask "& ~31;" becomes "& ~127;" and the clear "memset(..., 0, 32)" becomes 128. Idempotent.
#
#   python -P tools/dcbz128.py [--dir app/generated]
import argparse
import glob
import os
import re


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dir', default='app/generated')
    args = ap.parse_args()
    sites = changed_files = 0
    for path in sorted(glob.glob(os.path.join(args.dir, 'renut_recomp.*.cpp'))):
        with open(path, encoding='utf-8') as f:
            lines = f.readlines()
        changed = False
        i = 0
        while i < len(lines):
            if re.match(r'\s*// dcbz ', lines[i]):
                sites += 1
                # the instruction's own lines: up to the next guest instruction comment
                j = i + 1
                while j < len(lines) and not re.match(r'\s*// [a-z]', lines[j]) and j < i + 6:
                    new = lines[j]
                    if re.search(r'\) & ~31;\s*$', new):
                        new = re.sub(r'\) & ~31;(\s*)$', r') & ~127;\1', new)
                    new = re.sub(r'(memset\(\(void\*\)REX_RAW_ADDR\([^)]*\), 0, )32\)', r'\g<1>128)', new)
                    if new != lines[j]:
                        lines[j] = new
                        changed = True
                    j += 1
                i = j
                continue
            i += 1
        if changed:
            changed_files += 1
            with open(path, 'w', encoding='utf-8', newline='') as f:
                f.writelines(lines)
    print(f'dcbz: {sites} sites, {changed_files} files changed')


if __name__ == '__main__':
    main()
