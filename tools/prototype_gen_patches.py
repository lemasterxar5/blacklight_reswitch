#!/usr/bin/env python3
"""prototype-nx (2026-12-26): the port's own patches in the generated code, put in by tools/post_codegen.py as its last
step (they were made by hand in app/generated before, which no code generation kept).

  - sub_8267D740 (1.1.0's crash fix, app/src/cpu/prototype_natives.cpp prototype_fix_8267D740): a node missing from its
    11-entry ring ends the search at 11, and the "next" one is then read past the ring's end. The ring's first entry is
    taken instead, as the code does for its last one.

(The stream request fix, prototype_fix_stream_busy, needs no patch: sub_82AE6210 and sub_82AE4EF8 are generated with calls
of sub_82AE5DC0 through its hook.)

    python tools/prototype_gen_patches.py --gen app/generated [--restore]
"""
import glob
import os
import re
import sys

MARK = '  // prototype_gen_patches\n'
DECL = 'extern "C" bool prototype_fix_8267D740_on();' + MARK
FUNC = 'DEFINE_REX_FUNC(sub_8267D740) {\n'
LOAD = '\tctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);\n'
FIX = ('\tif (ctx.r9.u32 == 11 && prototype_fix_8267D740_on()) ctx.r9.u64 = REX_LOAD_D_U32(ctx.r11.u32, -4); else' + MARK)


def restore(text):
    return text.replace(DECL, '').replace(FIX, '')


def apply(text):
    text = restore(text)
    start = text.index(FUNC)
    end = text.index('\n}\n', start)
    body = text[start:end]
    # The path with a neighbour on both sides: from loc_8267DAA0 to loc_8267DADC, its one lwzx.
    path = re.search(r'\nloc_8267DAA0:\n.*?\nloc_8267DADC:\n', body, re.S)
    if not path or path.group(0).count(LOAD) != 1:
        sys.exit('prototype_gen_patches: sub_8267D740 is not the code this patch was written for')
    body = body[:path.start()] + path.group(0).replace(LOAD, FIX + LOAD) + body[path.end():]
    return text[:start] + DECL + body + text[end:]


def main():
    gen = sys.argv[sys.argv.index('--gen') + 1]
    for p in sorted(glob.glob(os.path.join(gen, 'renut_recomp.*.cpp'))):
        with open(p, encoding='utf-8', newline='') as f:
            old = f.read()
        if FUNC not in old:
            continue
        new = restore(old) if '--restore' in sys.argv else apply(old)
        if new != old:
            with open(p, 'w', encoding='utf-8', newline='') as f:
                f.write(new)
        print('prototype_gen_patches: sub_8267D740 %s (%s)' % (
            'restored' if '--restore' in sys.argv else 'patched', os.path.basename(p)))
        return
    sys.exit('prototype_gen_patches: no sub_8267D740 in ' + gen)


if __name__ == '__main__':
    main()
