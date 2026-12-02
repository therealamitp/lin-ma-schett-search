"""Insert a block of identical greatest labels. Integer arithmetic throughout."""
from collections import defaultdict
from functools import lru_cache
from itertools import accumulate
from math import comb


@lru_cache(None)
def choices(old, block, used):
    sites = old + block - used
    full = comb(sites, used) if sites >= used else 0
    marked = comb(sites - 1, used - 1) if 0 < used <= sites else 0
    return full, marked


@lru_cache(None)
def transitions(e, o, h, k):
    """(new e, new o, new h, multiplicity) from the 3-type forest determinant."""
    terms = []
    for a in range(min(k, (e+k)//2)+1):
        x, u = choices(e, k, a)
        for b in range(max(0, k-a-(h+k)//2), min(k-a, (o+k)//2)+1):
            c = k-a-b
            y, v = choices(o, k, b)
            z, w = choices(h, k, c)
            ways = x*y*z - u*v*z - u*y*w - x*v*w - 2*u*v*w
            if ways:
                assert ways > 0
                terms.append((e+k-2*a, o+k-2*b, h+k-2*c, ways))
    return terms


def insert(states, k):
    new = defaultdict(int)
    for (e, o, h), old_count in states.items():
        for ne, no, nh, ways in transitions(e, o, h, k):
            new[ne, no, nh] += old_count*ways
    return dict(new)


def states_for(parts):
    states = {(1, 0, 0): 1}
    for k in parts:
        states = insert(states, k)
    return states


def rows_for(parts, states=None):
    if states is None:
        states = states_for(parts)
    rows = {}
    for (e, o, h), n in states.items():
        row = rows.setdefault(e//2, {})
        row[o//2] = row.get(o//2, 0) + n
    numerator = 1
    for total, k in zip(accumulate(parts), parts):
        numerator *= comb(total+k, k)
    assert sum(states.values())*(sum(parts)+1) == numerator
    return {i: [row.get(j, 0) for j in range(max(row)+1)] for i, row in rows.items()}
