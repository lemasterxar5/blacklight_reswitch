#!/usr/bin/env python3
"""prototype-nx (2026-11-28): the localized copies' stvlx / stvrx pairs of one vector as one 16-byte store.

`stvlx v,ea` writes the vector's first 16 - (ea & 15) guest bytes at ea; `stvrx v,ea + 16` its last (ea & 15) bytes
before ea + 16. Together: the 16 bytes at [ea, ea + 16), the unaligned store PowerPC code builds them for. The
generator writes each as its own variable-length store (rex::ppc::StoreVectorLeft / Right), with the policy's Note
and Stopped around it. Prototype's skinning (sub_8281B940) stores each 24-byte vertex as two such pairs: four
variable-length stores a vertex.

A pair is rewritten only when it is proven to be one: inside one block (no label, goto or return between the two),
the stvrx's address is the stvlx's plus 16 (the same register terms, the constants of `l_rN.s64 = K;` assignments
found before the stvlx in the same block and not assigned again before the stvrx), and nothing between the two
reads or writes guest memory, calls anything, or writes the vector or an address register. The pair then becomes,
at the stvrx's place (where the last of its bytes was written):

    ea = <stvlx address>;
    if (s.Note((u32)(ea), 16u)) { prototype::pack::StoreVector16(REX_RAW_ADDR(ea), l_vN.u8); REX_CARD(ea);
                                  REX_CARD(ea + 16); }
    if (s.Stopped()) return;
    ea = <stvrx address>;

the same bytes at the same addresses, the same page cards (the stvlx's at ea, the stvrx's at ea + 16), and ea left
as the stvrx left it. In the Fast policy (the Switch's in-place copies) Note is true and Stopped false.

  python tools/merge_split_stores.py [--hot app/generated/hot] [--check]
Run after tools/localize_native.py (post_codegen.py). Idempotent. --check: exit 1 if a provable pair is left.
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

LEFT = re.compile(r'^\tif \(s\.Note\(\(u32\)\(ea\), 16u - \(\(u32\)\(ea\) & 0xFu\)\)\) REX_STVLX_C\(ea, ((?:l_|ctx\.)v\d+)\);$')
RIGHT = re.compile(r'^\tif \(s\.Note\(\(u32\)\(ea\) & ~0xFu, \(u32\)\(ea\) & 0xFu\)\) REX_STVRX_C\(ea, ((?:l_|ctx\.)v\d+)\);$')
STOP = '\tif (s.Stopped()) return;'
EA = re.compile(r'^\tea = (.+);$')
CONST = re.compile(r'^\t((?:l_|ctx\.)r\d+)\.s64 = (-?\d+);$')
TERM = re.compile(r'^((?:l_|ctx\.)r\d+)\.u32$')
# What a statement between the pair may not do.
MEMORY = re.compile(r'REX_RAW_ADDR|REX_LOAD|REX_STORE|REX_ST[A-Z]|REX_PREFETCH|f_sub_|__imp__|\bbase\b|\bs\.|#')
BLOCK_END = re.compile(r'^\s*(loc_[0-9A-F]+:|.*\bgoto\b|.*\breturn\b|\}|\{)')


def terms(expr):
    """The address as (registers, constant) or None when it is not a sum of `l_rN.u32` terms."""
    regs = []
    for t in (p.strip() for p in expr.split('+')):
        m = TERM.match(t)
        if not m:
            return None
        regs.append(m.group(1))
    return regs


def value(regs, consts):
    """Registers with a known constant folded: (the others, sorted; the constant)."""
    rest, k = [], 0
    for r in regs:
        if r in consts:
            k += consts[r]
        else:
            rest.append(r)
    return sorted(rest), k


def writes(line, name):
    """Whether the statement writes register `name` (l_rN or l_vN): a field assignment or a simde store into it."""
    n = re.escape(name)
    return (re.search(r'(^|[^\w.])' + n + r'\.\w+(\[\d+\])?\s*=[^=]', line) is not None or
            re.search(r'_store_\w*\(\(?(simde__m128i?\*\))?' + n + r'\.', line) is not None)


def rewrite(lines):
    """Every provable pair found on the text as generated, then rewritten from the last to the first (a rewrite
    adds lines a later pair's analysis would read as the end of its block)."""
    out = list(lines)
    pairs = []
    i = 0
    while i < len(out):
        m = LEFT.match(out[i])
        if not (m and i >= 1 and i + 1 < len(out) and out[i + 1] == STOP):
            i += 1
            continue
        vec = m.group(1)
        if i >= 3 and out[i - 2] == '#endif' and out[i - 3].endswith('} else {'):
            i += 1  # the generated fallback of a pair localize_native merged already
            continue
        ea_l = EA.match(out[i - 1])
        regs_l = terms(ea_l.group(1)) if ea_l else None
        if regs_l is None:
            i += 1
            continue
        # The block's constants up to the stvlx.
        consts = {}
        j = i - 2
        start = j
        while j >= 0 and (out[j] == STOP or not BLOCK_END.match(out[j])):  # a Stopped return keeps registers
            start = j
            j -= 1
        for k in range(start, i - 1):
            c = CONST.match(out[k])
            if c:
                consts[c.group(1)] = int(c.group(2))
            else:
                for r in list(consts):
                    if writes(out[k], r):
                        del consts[r]
        left_value = value(regs_l, consts)
        # The stvrx of the same vector, with nothing in between that touches memory, the vector or the registers.
        k = i + 2
        found = None
        written = set()
        while k < len(out):
            line = out[k]
            r = RIGHT.match(line)
            if r and r.group(1) == vec and k + 1 < len(out) and out[k + 1] == STOP:
                found = k
                break
            if LEFT.match(line) or RIGHT.match(line) or BLOCK_END.match(line):
                break
            if EA.match(line) and k + 1 < len(out) and RIGHT.match(out[k + 1]):
                k += 1
                continue
            if EA.match(line):  # an address for something else: a memory access follows
                break
            if MEMORY.search(line) or writes(line, vec):
                break
            c = CONST.match(line)
            if c:
                consts[c.group(1)] = int(c.group(2))
                written.add(c.group(1))
            else:
                for reg in re.findall(r'((?:l_|ctx\.)r\d+)\.\w+\s*=[^=]', line):
                    written.add(reg)
                    consts.pop(reg, None)
            k += 1
        if found is None:
            i += 1
            continue
        ea_r = EA.match(out[found - 1])
        regs_r = terms(ea_r.group(1)) if ea_r else None
        if regs_r is None or any(r in written for r in regs_l):
            i += 1
            continue
        right_value = value(regs_r, consts)
        if right_value[0] != left_value[0] or right_value[1] != left_value[1] + 16:
            i += 1
            continue
        pairs.append((i, found, ea_l.group(1), ea_r.group(1), vec))
        i = found + 2
    for i, found, a, b, vec in reversed(pairs):
        # localize_native's merged form (merge_vector_stores), with its run-time guard: the 16 bytes in one straight
        # host run (banjo::hand::detail::Straight); otherwise the pair as generated, at the stvrx's place.
        merged = [
            '#if !defined(SASRT_HOT_MERGED_STORES_OFF)',
            '	if (uint32_t(%s) == uint32_t(%s) + 16u && ::banjo::hand::detail::Straight(uint32_t(%s), 16u)) '
            '[[likely]] {' % (b, a, a),
            '		ea = %s;' % a,
            '		if (s.Note((u32)(ea), 16u)) { simde_mm_storeu_si128((simde__m128i*)REX_RAW_ADDR(ea), '
            'REX_BSWAP128(simde_mm_load_si128((simde__m128i*)%s.u8))); REX_CARD(ea); REX_CARD(ea + 16u); }' % vec,
            '		if (s.Stopped()) return;',
            '		ea = %s;' % b,
            '	} else {',
            '#endif',
            out[i - 1], out[i], out[i + 1],
            out[found - 1], out[found], out[found + 1],
            '#if !defined(SASRT_HOT_MERGED_STORES_OFF)',
            '	}',
            '#endif',
        ]
        out[found - 1:found + 2] = merged
        del out[i - 1:i + 2]
    done = len(pairs)
    return out, done


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--hot', default=os.path.join(ROOT, 'app', 'generated', 'hot'))
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    total = files = 0
    for path in sorted(glob.glob(os.path.join(a.hot, 'n_*.h'))):
        text = open(path, encoding='utf-8').read()
        lines, n = rewrite(text.split('\n'))
        if n and not a.check:
            open(path, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines))
            files += 1
        total += n
    print(f'merge_split_stores: {total} stvlx/stvrx pairs merged in {files} copies')
    if a.check and total:
        sys.exit(1)


if __name__ == '__main__':
    main()
