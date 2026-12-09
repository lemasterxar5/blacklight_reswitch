#!/usr/bin/env python3
"""prototype-nx (2026-11-27): checks each candidate hook address against the argument registers its Renut handler takes.

tools/arg_regs_compare.py compares a hooked function's argument reads with Katamari's tree (the base's own generated
code), which a port without Katamari's disc does not have. This compares them with the handler instead: a bound hook
runs `HostToGuestFunction<handler>`, which passes the handler's parameters from r3, r4, ... (integers and pointers) and
f1, f2, ... (float, double), so the function at the address should read no argument register beyond those. Reads come
from arg_regs_compare.entry_reads (the guest instructions up to the first call / return / branch). Verdicts:
  ok      - every argument register read is one the handler takes
  EXTRA   - the function reads an argument register the handler does not take (a wrong function, or another form of
            the call: check by hand)
  ?       - handler not found or not parsed (a raw hook, a macro): check by hand
A function may read fewer than the handler takes (an argument it ignores at this XDK): reported, not failed.

  python tools/hook_handler_args.py --pairs out/hooks7978/candidates.txt [--hooks app/src/renut_engine/gpu/d3d/hooks]
--pairs: lines `NAME ADDR` (the D3D name, as in the hook comments, and our address).
"""
import argparse
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import arg_regs_compare as arc  # noqa: E402
import reg_liveness as rl  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FLOATS = {'float', 'double', 'f32', 'f64'}


def handler_params(hookdir):
    """handler base name -> list of 'r'/'f' per parameter."""
    out = {}
    text = ''
    for p in glob.glob(os.path.join(hookdir, '*.cpp')) + glob.glob(os.path.join(hookdir, '*.h')):
        text += open(p, encoding='utf-8', errors='ignore').read() + '\n'
    for m in re.finditer(r'(?m)^(?:template\s*<[^>]*>\s*)?(?:static\s+|inline\s+)*[\w:<>]+[\s\*&]+(\w+)\s*\(([^)]*)\)\s*'
                         r'(?:noexcept\s*)?\{', text):
        name, params = m.group(1), m.group(2).strip()
        if name in ('if', 'for', 'while', 'switch', 'return'):
            continue
        kinds = []
        if params and params != 'void':
            for prm in params.split(','):
                toks = prm.replace('*', ' * ').split()
                kinds.append('f' if toks and (toks[0] in FLOATS or (len(toks) > 1 and toks[-2] in FLOATS)) else 'r')
        out.setdefault(name, kinds)
    return out


def hook_handlers(hookdir):
    """D3D name (the comment's first word) -> handler expression, from the hook lines."""
    out = {}
    for p in glob.glob(os.path.join(hookdir, '*.cpp')):
        for line in open(p, encoding='utf-8', errors='ignore'):
            m = re.match(r'\s*BANJO_RENUT_(?:UNHOOKED_)?HOOK(?:_SHARED)?\(sub_\w+,\s*([^)]+?)\);\s*//\s*([A-Za-z0-9_]+)', line)
            if m:
                out.setdefault(m.group(2), m.group(1).strip())
    return out


def expected_mask(kinds):
    mask, r, f = 0, 3, 1
    for k in kinds:
        if k == 'f':
            if f <= 13:
                mask |= rl.F(f)
            f += 1
        else:
            if r <= 10:
                mask |= rl.R(r)
            r += 1
    return mask


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--pairs', required=True)
    ap.add_argument('--hooks', default=os.path.join(ROOT, 'app', 'src', 'renut_engine', 'gpu', 'd3d', 'hooks'))
    ap.add_argument('--gen', default=os.path.join(ROOT, 'app', 'generated'))
    a = ap.parse_args()
    params = handler_params(a.hooks)
    handlers = hook_handlers(a.hooks)
    tree = arc.load_tree(a.gen)
    counts = {'ok': 0, 'EXTRA': 0, '?': 0}
    for line in open(a.pairs):
        p = line.split()
        if len(p) < 2:
            continue
        name, addr = p[0], 'sub_' + p[1].upper().replace('0X', '')
        h = handlers.get(name)
        base = re.sub(r'<.*', '', h) if h else None
        if addr not in tree:
            print(f'?      {name:50s} {addr}: not a function of this tree')
            counts['?'] += 1
            continue
        reads = arc.entry_reads(tree[addr][4])
        if base not in params:
            print(f'?      {name:50s} {addr}: handler {h} not parsed; reads {" ".join(rl.reg_names(reads)) or "-"}')
            counts['?'] += 1
            continue
        exp = expected_mask(params[base])
        extra = reads & ~exp
        verdict = 'EXTRA' if extra else 'ok'
        counts[verdict] += 1
        note = f'reads {" ".join(rl.reg_names(reads)) or "-"}; handler takes {len(params[base])} ({"".join(params[base])})'
        if extra:
            note += f'; extra {" ".join(rl.reg_names(extra))}'
        print(f'{verdict:6s} {name:50s} {addr}: {note}')
    print(f'# {counts}', file=sys.stderr)


if __name__ == '__main__':
    main()
