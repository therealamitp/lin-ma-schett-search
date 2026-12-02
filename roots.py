"""Exact root certificates. Lists of coefficients are in ascending order."""
from functools import reduce
from math import gcd


def trim(p):
    while p and p[-1] == 0:
        p.pop()
    return p


def primitive(p):
    trim(p)
    divisor = reduce(gcd, p, 0)
    return [v//divisor for v in p] if divisor > 1 else p


def negative_remainder(p, q):
    # Each elimination step scales the dividend by a POSITIVE integer.
    p = list(p)
    while len(p) >= len(q):
        lc = q[-1]
        a = p[-1] if lc > 0 else -p[-1]
        k = len(p)-len(q)
        p = primitive([v*abs(lc) - (a*q[j-k] if j >= k else 0)
                       for j, v in enumerate(p)])
    return [-v for v in p]


def sturm(p):
    """Return (square-free degree, number of distinct real roots)."""
    p = primitive(list(p))
    if not p:
        raise ValueError('zero polynomial')
    if len(p) == 1:
        return 0, 0
    q = primitive([j*v for j, v in enumerate(p) if j])
    seq = [p, q]
    while True:
        r = negative_remainder(seq[-2], seq[-1])
        if not r:
            break
        seq.append(r)
    def variations(at_minus):
        signs = [(row[-1] < 0) ^ (at_minus and len(row)%2 == 0) for row in seq]
        return sum(a != b for a, b in zip(signs, signs[1:]))
    # The last nonzero remainder is the gcd up to a scalar. Dividing the
    # entire chain by it leaves endpoint sign variations unchanged.
    return len(p)-len(seq[-1]), variations(True)-variations(False)


def good(row):
    # For positive reciprocal rows, pair roots via t -> 1/t. A sign
    # change across disjoint subintervals of (-1,0) gives two roots.
    if row != row[::-1] or row[0] <= 0:
        d, r = sturm(row)
        return d == r
    degree = len(row)-1
    if degree%2:
        q = [row[0]]
        for c in row[1:-1]:
            q.append(c-q[-1])
        assert q[-1] == row[-1]
    else:
        q = row
    half = (len(q)-1)//2
    if not half:
        return True
    # Evaluate q(-1/x) * x^degree at positive integer x, ordered by x.
    signs = []
    for x in (1,2,3,4,6,8,12,16,24,32,64,128,256,1024,16384):
        value = 0
        for j, a in enumerate(q):
            value = value*x + (-a if j%2 else a)
        if value:
            signs.append(value > 0)
    signs.append(q[0] > 0)
    if sum(a != b for a,b in zip(signs,signs[1:])) == half:
        return True
    d, r = sturm(q)
    return d == r
