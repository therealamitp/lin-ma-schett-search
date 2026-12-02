"""Explicit leaf insertion, forest removal and block insertion cross-checks."""
if not __debug__:
    raise RuntimeError("Run with Python assertions enabled for exact verification.")

from collections import Counter
from itertools import combinations, product
from random import Random
from insertion import rows_for
from roots import sturm, good
import pilot


def leaf_insert(tree, label):
    root, children = tree
    leaf = (label, ())
    for j in range(len(children)+1):
        if (j == 0 or children[j-1][0] <= label) and (j == len(children) or label <= children[j][0]):
            yield root, children[:j]+(leaf,)+children[j:]
    for j, child in enumerate(children):
        for changed in leaf_insert(child, label):
            yield root, children[:j]+(changed,)+children[j+1:]


def score(tree, level=0):
    children = tree[1]
    even = int(len(children)%2 == 0)
    e, o = (even, 0) if level%2 == 0 else (0, even)
    for child in children:
        ce, co = score(child, level+1)
        e, o = e+ce, o+co
    return e, o


def direct(parts):
    trees = {(0, ())}
    for label, k in enumerate(parts, 1):
        for _ in range(k):
            trees = {s for t in trees for s in leaf_insert(t, label)}
    bins = Counter((e//2, o//2) for e,o in map(score, trees))
    return {i: [bins[i,j] for j in range(1+max(b for a,b in bins if a==i))]
            for i,_ in bins}


def compositions(n, count):
    for cuts in combinations(range(1,n),count-1):
        ends = (0,)+cuts+(n,)
        yield tuple(b-a for a,b in zip(ends,ends[1:]))


def main():
    for n in range(1,8):
        for r in range(1,n+1):
            for p in compositions(n,r):
                assert direct(p) == rows_for(p) == pilot.slice_rows(p), p
    for r in (1,2,3):
        for p in compositions(16,r):
            assert rows_for(p) == pilot.slice_rows(p), p
    rng = Random(20261202)
    for p in [[1,5,9,5,1],[4,12,13,6,1],[1],[0,0,1],[1,0,2,0,1]] + [
        [rng.randint(-10,10) for _ in range(rng.randint(1,12))]+[1] for _ in range(100)]:
        d,r = pilot.real_root_counts(p)
        assert (d,r) == sturm(p) and good(p) == (d==r), p
    print('127 compositions through size 7: all three coefficient engines agree.')
    print('121 size-16 pilot compositions: both coefficient tables agree.')
    print('105 polynomial controls: integer Sturm agrees with SymPy.')
if __name__ == '__main__':
    main()
