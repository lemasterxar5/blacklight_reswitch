#!/usr/bin/env python3
"""prototype-nx (2026-11-27): leads for the Renut hooks that tools/xdk_sigmatch.py's `find` could not place, from the
tables' own data only (no reference game's tree or image is needed, which renut_sigmatch.py / d3d_align.py need).

The Direct3D library is linked in the same order in every game of nearby XDKs (d3d_align.py's premise). A signature
table (tools/xdk_2.0.NNNN_renut_sigs.json) holds each hook's address and instruction count in its own game. The hooks
`find` placed in this game, and that two tables agree on, are anchors: reference address -> our address. For a hook not
placed, its two neighbouring anchors in the reference give a window of our functions; the hooks of the reference
inside the same window are aligned in order onto our functions there by instruction count (a monotone assignment that
minimises the size differences). Every output line is a LEAD: it is checked by the code that forms it (argument
registers, the fields it touches, its callers) before it becomes a hook.

  python tools/hook_order_align.py --gen app/generated --anchors out/hooks7978/anchors.txt \
      --table tools/xdk_2.0.6534_renut_sigs.json [--table tools/xdk_2.0.5632_renut_sigs.json] --out out/hooks7978/leads.txt

--anchors: lines `NAME ADDR` (our address) of the hooks placed with certainty.
Output per table and hook: name, lead address, our size / reference size, the window, and the ratio of sizes.
"""
import argparse
import glob
import json
import os
import re


def our_functions(gen):
    """(address, instruction count) of every function of the generated tree, sorted."""
    funcs = {}
    for path in glob.glob(os.path.join(gen, '*_recomp.*.cpp')):
        cur = None
        with open(path, encoding='utf-8', errors='ignore') as f:
            for line in f:
                m = re.match(r'(?:DEFINE_REX_FUNC|PPC_FUNC_IMPL|REX_FUNC_IMPL)\((?:__imp__)?sub_([0-9A-F]{8})\)', line)
                if m:
                    cur = int(m.group(1), 16)
                    funcs[cur] = 0
                elif cur is not None and re.match(r'\s*// [a-z]', line):
                    funcs[cur] += 1
    return sorted(funcs.items())


def align(refs, ours):
    """Monotone assignment of reference hooks (sorted by address, sizes) to our functions (sorted, sizes), each of ours
    used once, minimising the sum of |log size ratio|; refs may be left unassigned only if there are fewer of ours."""
    import math
    n, m = len(refs), len(ours)
    if n == 0 or m == 0:
        return {}
    INF = float('inf')
    cost = lambda a, b: abs(math.log((a + 1) / (b + 1)))
    # dp[i][j]: best cost placing refs[:i] onto ours[:j]
    dp = [[INF] * (m + 1) for _ in range(n + 1)]
    back = [[None] * (m + 1) for _ in range(n + 1)]
    for j in range(m + 1):
        dp[0][j] = 0.0
    for i in range(1, n + 1):
        for j in range(1, m + 1):
            skip = dp[i][j - 1]
            take = dp[i - 1][j - 1] + cost(refs[i - 1][1], ours[j - 1][1])
            if take <= skip:
                dp[i][j], back[i][j] = take, 'take'
            else:
                dp[i][j], back[i][j] = skip, 'skip'
    out, i, j = {}, n, m
    if dp[n][m] == INF:
        return {}
    while i > 0 and j > 0:
        if back[i][j] == 'take':
            out[refs[i - 1][0]] = ours[j - 1]
            i, j = i - 1, j - 1
        else:
            j -= 1
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--gen', required=True)
    ap.add_argument('--anchors', required=True)
    ap.add_argument('--table', action='append', required=True)
    ap.add_argument('--out', required=True)
    a = ap.parse_args()
    ours = our_functions(a.gen)
    addrs = [x[0] for x in ours]
    anchors = {}
    for line in open(a.anchors):
        p = line.split()
        if len(p) >= 2:
            anchors[p[0]] = int(p[1], 16)
    lines = []
    for tpath in a.table:
        table = json.load(open(tpath))
        entries = {n: v for n, v in table.items() if isinstance(v, dict) and 'address' in v}
        tag = os.path.basename(tpath)
        pairs = sorted((int(v['address'], 16), anchors[n], n) for n, v in entries.items() if n in anchors)
        bad = sum(1 for k in range(1, len(pairs)) if pairs[k][1] <= pairs[k - 1][1])
        lines.append(f'# {tag}: {len(pairs)} anchors, {bad} out of order')
        pairs = [p for k, p in enumerate(pairs)
                 if (k == 0 or p[1] > pairs[k - 1][1]) and (k == len(pairs) - 1 or p[1] < pairs[k + 1][1])]
        todo = sorted((int(v['address'], 16), n, v['instructions']) for n, v in entries.items() if n not in anchors)
        # group the hooks still to place by the anchor window they fall in
        windows = {}
        for ra, n, size in todo:
            lo = max((p for p in pairs if p[0] < ra), default=None)
            hi = min((p for p in pairs if p[0] > ra), default=None)
            if lo is None or hi is None:
                lines.append(f'{n:52s} -          outside the anchors ({tag})')
                continue
            windows.setdefault((lo, hi), []).append((n, size))
        for (lo, hi), refs in sorted(windows.items()):
            cand = [f for f in ours if lo[1] < f[0] < hi[1] and f[0] not in anchors.values()]
            got = align(refs, cand)
            for n, size in refs:
                if n in got:
                    addr, osize = got[n]
                    lines.append(f'{n:52s} {addr:08X}  {osize:4d}/{size:<4d} window {lo[2]}..{hi[2]} '
                                 f'({len(cand)} ours, {len(refs)} refs) [{tag}]')
                else:
                    lines.append(f'{n:52s} -          no slot: window {lo[2]}..{hi[2]} ({len(cand)} ours, '
                                 f'{len(refs)} refs) [{tag}]')
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    open(a.out, 'w').write('\n'.join(lines) + '\n')
    print('\n'.join(l for l in lines if l.startswith('#')))


if __name__ == '__main__':
    main()
