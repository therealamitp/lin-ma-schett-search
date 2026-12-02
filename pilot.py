"""Replay the size-16 controls. Tested with CPython 3.8.10 and SymPy 1.13.3."""
from collections import defaultdict
from functools import lru_cache
from itertools import accumulate, combinations, product
from math import comb
from sympy import Poly, QQ, Symbol, oo

t = Symbol("t")


@lru_cache(maxsize=None)
def forest(inventory, depth_parity):
    """Counts keyed by (parity of root count, even-level count, odd-level count)."""
    if not any(inventory):
        return {(0, 0, 0): 1}

    first_label = next(i for i, count in enumerate(inventory) if count)
    remaining = list(inventory)
    remaining[first_label] -= 1
    counts = defaultdict(int)
    for inside in product(*(range(count + 1) for count in remaining)):
        after = tuple(n - k for n, k in zip(remaining, inside))
        children = forest(inside, 1 - depth_parity)
        siblings = forest(after, depth_parity)
        for (child_parity, ce, co), ways_child in children.items():
            even_outdegree = child_parity == 0
            e = ce + int(even_outdegree and depth_parity == 0)
            o = co + int(even_outdegree and depth_parity == 1)
            for (sibling_parity, se, so), ways_siblings in siblings.items():
                key = (1 - sibling_parity, e + se, o + so)
                counts[key] += ways_child * ways_siblings
    return dict(counts)


def slice_rows(multiplicities):
    rows = defaultdict(lambda: defaultdict(int))
    for (parity, even_level, odd_level), ways in forest(multiplicities, 1).items():
        even_level += int(parity == 0)  # Account for the separate root labeled zero.
        rows[even_level // 2][odd_level // 2] += ways

    expected_numerator = 1
    for prefix, part in zip(accumulate(multiplicities), multiplicities):
        expected_numerator *= comb(prefix + part, part)
    total = sum(sum(row.values()) for row in rows.values())
    assert (sum(multiplicities) + 1) * total == expected_numerator
    return {i: [row[j] for j in range(max(row) + 1)] for i, row in rows.items()}


def real_root_counts(coeffs):
    f = Poly.from_list(list(reversed(coeffs)), t, domain=QQ)
    g = f.sqf_part()
    return g.degree(), int(g.count_roots(-oo, oo))


def quartic_delta(row):
    a, b, c, b2, a2 = row
    assert (a, b) == (a2, b2) and a > 0
    return b*b - 4*a*(c - 2*a)


def replay():
    assert slice_rows((2, 2)) == {0: [1, 10, 1], 1: [3, 3]}
    artificial = [1, 5, 9, 5, 1]
    assert quartic_delta(artificial) == -3
    assert real_root_counts(artificial) == (4, 0)
    assert real_root_counts([4, 12, 13, 6, 1]) == (2, 2)

    rows = slice_rows((6, 4, 6))
    assert sum(map(sum, rows.values())) == 4059491436
    assert rows[4] == [2038019, 68360776, 180894990, 68360776, 2038019]
    assert quartic_delta(rows[4]) == 3231754160377824

    for labels in (1, 2, 3):
        compositions = slices = failures = 0
        for cuts in combinations(range(1, 16), labels - 1):
            ends = (0,) + cuts + (16,)
            multiplicities = tuple(b - a for a, b in zip(ends, ends[1:]))
            compositions += 1
            for coeffs in slice_rows(multiplicities).values():
                degree, real = real_root_counts(coeffs)
                failures += int(real < degree)
                slices += 1
        print(labels, compositions, slices, failures)
        assert (compositions, slices, failures) == {
            1: (1, 8, 0), 2: (15, 120, 0), 3: (105, 840, 0)
        }[labels]


if __name__ == "__main__":
    replay()
