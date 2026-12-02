"""Replay entire layers, ordered first-block shards, or a seeded mixed panel."""
if not __debug__:
    raise RuntimeError("Run with Python assertions enabled for exact verification.")

import argparse
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
from random import Random
from insertion import insert, rows_for, states_for
from roots import good, sturm


def layer(n, first=None):
    def visit(parts, states, left):
        if left == 0:
            yield parts, states
        for k in range(1, left+1):
            yield from visit(parts+(k,), insert(states,k), left-k)
    for k in ([first] if first is not None else range(1,n+1)):
        yield from visit((k,), insert({(1,0,0):1},k), n-k)


def panel():
    rng = Random(20261202)
    for n in range(18,41):
        group = set()
        for a,b in ((2,3),(3,2),(2,2),(3,3),(4,2),(1,4)):
            p = []
            while sum(p)<n:
                p.append(min((a,b)[len(p)%2],n-sum(p)))
            group.add(tuple(p))
        for a,b,c in ((2,2,2),(1,2,4),(4,1,2),(3,5,2),(6,1,3)):
            group.add((a,b,c,n-a-b-c))
        for a in (1,2,4):
            for b in (2,3,5):
                group.add((a,1,b,1,n-a-b-2))
        for _ in range(16):
            cuts = [0]+[j for j in range(1,n) if rng.getrandbits(1)]+[n]
            group.add(tuple(b-a for a,b in zip(cuts,cuts[1:])))
        for p in sorted(group):
            yield p,states_for(p)


def audit(stream, description):
    digest = sha256()
    counts, degrees = Counter(), Counter()
    best = None
    cases = slices = quartics = failures = 0
    for parts, states in stream:
        rows = rows_for(parts, states)
        counts[len(parts)] += 1
        cases += 1
        for i, row in sorted(rows.items()):
            slices += 1
            degrees[len(row)-1] += 1
            item = [parts,i,row]
            digest.update((json.dumps(item,separators=(',',':'))+'\n').encode('ascii'))
            if not good(row):
                failures += 1
                with open('candidate.json','x') as output:
                    json.dump(dict(parts=parts,i=i,row=row,root_counts=sturm(row)),output)
                raise RuntimeError('Frozen first failing row in candidate.json')
            if len(row)==5 and row==row[::-1] and row[1]:
                quartics += 1
                a,b,c = row[:3]
                delta = b*b-4*a*(c-2*a)
                key = (Fraction(delta,b*b),parts,i)
                if best is None or key < best[0]:
                    best = (key,dict(parts=parts,i=i,row=row,delta=delta,ratio=str(key[0])))
    return dict(scope=description, compositions=cases, nonzero_slices=slices,
                failures=failures, reciprocal_quartics=quartics,
                by_label_count=dict(sorted(counts.items())),by_degree=dict(sorted(degrees.items())),
                closest_quartic=best[1] if best else None, row_sha256=digest.hexdigest())


def main():
    ap=argparse.ArgumentParser()
    group=ap.add_mutually_exclusive_group(required=True)
    group.add_argument('--size',type=int)
    group.add_argument('--panel',action='store_true')
    ap.add_argument('--first',type=int)
    ap.add_argument('--check',type=Path)
    ap.add_argument('--out',type=Path)
    args=ap.parse_args()
    if args.panel:
        if args.first: ap.error('--first needs --size')
        stream,desc=panel(),'structured and seeded panel, sizes 18 through 40'
    else:
        if args.size<1 or (args.first is not None and not 1<=args.first<=args.size):
            ap.error('invalid layer or first block')
        stream,desc=layer(args.size,args.first),dict(size=args.size,first=args.first)
    result=audit(stream,desc)
    if args.size:
        expected = 2**(args.size-1) if args.first is None else 2**max(0,args.size-args.first-1)
        assert result['compositions']==expected
    rendered=json.dumps(result,indent=2)+'\n'
    if args.check:
        assert json.loads(rendered)==json.loads(args.check.read_text()),'manifest differs'
    if args.out: args.out.write_text(rendered)
    print(rendered,end='')
if __name__=='__main__':
    main()
