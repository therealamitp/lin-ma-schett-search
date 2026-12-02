# Find one negative integer that disproves Lin and Ma’s Conjecture 5.1

You are the lead researcher on a computational combinatorics project. Try to settle Conjecture 5.1 of Zhicong Lin and Jun Ma on the real roots of reduced multiset Schett polynomials. Execute the research, formalize the decisive mathematics in Lean 4, and publish the work to GitHub. A successful disproof should fit in three lines: the ordered multiplicities and slice index, one exact negative integer, and the mathematical reason its sign contradicts the conjecture. Let the evidence determine the conclusion.

## 1. Know exactly what would settle it

Take an ordered tuple of positive integers `p = (p₁, …, pᵣ)` and let `N = sum(p)`. Use one vertex labeled zero and exactly `pⱼ` vertices labeled `j`. A valid tree is a rooted plane tree. Its root is zero, each path from root to leaf has weakly increasing labels, and the children of each vertex have weakly increasing labels from left to right. Equal-label occurrences are indistinguishable. Equal-label siblings can still have different subtrees, and their left-to-right order matters.

The root is at level zero. Count every vertex, including leaves, whose number of children is even. Write `ee(T)` for how many of those vertices are on even levels and `oe(T)` for how many are on odd levels. For a fixed integer `i ≥ 0`, form the nonzero slice

$$
f_{p,i}(t)=\sum_{T:\,\lfloor ee(T)/2\rfloor=i} t^{\lfloor oe(T)/2\rfloor}.
$$

The conjecture says every such polynomial has only real roots. **A single legal pair `(p, i)` with one certified pair of nonreal conjugate roots disproves it.** The quantifier concerns a single fixed slice. A failure of interlacing between slices, a loss of stability under an arbitrary input, or a failure for the unsliced polynomial answers a different question.

At the start and immediately before claiming novelty, look up the exact statement, later papers citing it, independent research releases, and public code. As of December 2, 2026, Scott Schubr’s second public edition describes the unrestricted problem as open. It reports coverage of all multisets through 15 elements, every ordered prefix of total size at most five followed by an arbitrary final block, and other infinite families. Record the precise assumptions, dates, versions, and overlap. Treat these as attributed results until you check the relevant arguments or computations. If the full problem has already been settled, identify the earliest resolution and publish an explicitly credited replay or an independently new refinement.

- [Lin and Ma, original paper, Definition 1.1, Theorem 1.7, and Conjecture 5.1](https://arxiv.org/pdf/2104.10539)
- [Published journal article](https://doi.org/10.1016/j.jcta.2025.106010)
- [Schubr, second public edition, December 2, 2026](https://research.luminaryoddities.org/all-research?edition=2&paper=real-stability-real-rooted-slices-multiset-schett-polynomials)
- [Per Alexandersson’s problem tracker and discussion of the nearby Eulerian–Narayana result](https://github.com/PerAlexandersson/RealRooted/issues/1077)

## 2. Aim for a number whose sign proves the result

Start with palindromic quartic slices. For a genuine slice with ascending coefficients `[A, B, C, B, A]` and `A > 0`, set `u = t + 1/t`. Then

$$
f(t) = t^2\big[A u^2 + B u + (C-2A)\big],\qquad
D = B^2 - 4A(C-2A).
$$

**Find `D ≤ −1`.** For real `t ≠ 0`, the quantity `u` is real. A negative `D` prevents the quadratic in brackets from vanishing there, and `f(0)=A>0`. Consequently this quartic has zero real roots. Publish the full coefficient list so a reader can recompute the headline integer in one line. If a higher-degree slice is a monomial or a verified real-rooted factor times such a quartic, give the exact polynomial identity.

Use the synthetic polynomial with coefficients `[1, 5, 9, 5, 1]` to test the detector. It gives `D = −3` and zero real roots. These five numbers are a **unit test**. They become a research result only if independently derived from a legal tree slice. Conversely, a positive quartic discriminant alone does not settle its root count. Test the full polynomial.

Search every nonzero degree. For any candidate `f`, compute `g = f / gcd(f,f′)` over the rationals up to a nonzero scalar, count its distinct real roots `R` by Sturm’s theorem, and publish `R − deg(g)`. A negative value certifies a nonreal pair. Square-free reduction keeps repeated real roots from looking like a discovery. Constants pass trivially, and zero slices are skipped with a recorded convention.

If the cleanest witness has high degree, look for a short integer certificate. If the leading coefficient is `a > 0` and the degree is `d`, form the monic integer polynomial `G(x) = a^(d−1) f(x/a)`. Compute Newton sums `sₖ` over all roots of `G`, with multiplicity and `s₀=d`. Form `H[j,k] = sⱼ₊ₖ` for indices `0,…,d−1`. Find an integer vector `v` with `vᵀHv < 0`. If every root were real, this form would be a sum of squares of real numbers. Supply the vector, the negative integer, and the independent Sturm calculation. Prefer the shortest certificate a reader can fully verify.

## 3. Reproduce the pilot before extending it

The executable appendix computes the following by an exact forest recurrence. Coefficients appear in ascending powers. These are calibration data. Do not assign them discovery priority.

| Ordered multiplicities | Slice or coverage | Expected result |
| --- | --- | --- |
| `(2,2)` | All slices | `i=0: [1,10,1]`, `i=1: [3,3]`. Their coefficients count 18 trees in total. |
| `(6,4,6)` | All slices | 4,059,491,436 trees in total. Each of the eight nonzero slices has only real roots. |
| `(6,4,6)` | `i=4` | `[2038019,68360776,180894990,68360776,2038019]`. Its quartic certificate is `+3231754160377824`. |
| `N=16`, one to three labels | All 121 ordered compositions | 8, 120, and 840 nonzero slices for one, two, and three labels respectively. Zero failures across all 968. |

Save the implementation below as `pilot.py` and run it. Then build a second coefficient engine from a different decomposition. One route is largest-label insertion. When a new largest label appears `k` times, remove its vertices to recover the unique old tree. At each old vertex, the new children lie to the right of its old children and support an ordered forest made entirely of the new label. Track both depth parity and outdegree parity at each class of attachment sites. Sum over allocations of `k` vertices and parity changes. Prove why each valid tree occurs once. The two engines should share neither a generated coefficient table nor a transition routine.

Cross-check the engines against explicit small tree enumeration, including equal-label sibling subtrees of different shapes. For every tested composition verify the total number of trees using the original paper’s product formula. With `Pⱼ = p₁ + ⋯ + pⱼ` it is

$$
\frac{1}{N+1}\prod_{j=1}^{r}\binom{P_j+p_j}{p_j}.
$$

A correct total can hide incorrect slice assignments. Compare the full coefficient arrays on manageable inputs and on every claimed witness.

## 4. Search a finite frontier, then use the evidence to do mathematics

1. **Finish the first uncovered pilot range.** At `N=16` there are `2^15 = 32,768` ordered compositions. The appendix covers 121. The first new target is the **32,647 remaining compositions** with at least four labels. Preserve multiplicity order. Prove any symmetry used to combine cases. Cache common prefixes in the insertion engine, benchmark real throughput, and commit a replayable first batch before scaling.
2. **Choose breadth and depth deliberately.** After size 16, target a complete size-17 layer if throughput supports it. In parallelizable batches, try mixed repeated blocks at sizes 18 through 40. Use `(2,3,2,3,…)`, its ordered variants, `(a,1,b,1,c)`, and `(a,b,c,k)` with asymmetric prefixes. Include interiors, boundaries, and intermediate slices. Schubr reports regimes in which a very large last block protects some top slices. Record exactly which slices each theorem covers before allocating compute.
3. **Rank near misses by a scale-free quantity.** For reciprocal quartics with `B ≠ 0`, use the exact ratio `D/B²`. Multiplying a polynomial by a positive constant should not change priority. Perturb promising tuples by transferring one unit between blocks, splitting a block, merging adjacent blocks, or changing final-block size. Keep a seeded untargeted control stream. Record both selected candidates and the full number screened. A low positive score is a search hint.
4. **Try a proof while searching.** For example, study `p=(2,2,2,k)` for arbitrary positive `k`. Its prefix has six elements, just beyond the reported blanket prefix theorem. Check whether another theorem covers it. Derive the exact insertion formula and try to extend the interlacing or symmetric-matrix argument to all its slices, or prove a sign change in a concrete coefficient expression. A proved infinite subfamily is a legitimate scoped result. A general proof must cover every ordered composition and every nonzero slice.
5. **Set a real stopping condition.** A verified counterexample, a complete proof, or exhaustion of the available run budget with a durable checkpoint can end a run. If coverage is partial, list completed shards and gaps. If the full size-16 layer finishes without a failure, report it as finite coverage. Call an example smallest only after exhaustively excluding every smaller case in a stated ordering. Document any resource constraint and give an exact resume command.

## 5. Turn a candidate into a theorem

Freeze the first candidate as immutable JSON. Recompute it from the input tuple in a clean checkout with the second coefficient engine and a second exact root test. Try deliberately to invalidate it by checking root level, leaf parity, duplicate labels, sibling order, coefficient order, missing zero coefficients, and repeated roots. Minimize the witness only after freezing the original. Keep both records.

Use Lean 4 with pinned Lean and mathlib versions. Formalize the admissible multiset and slice definition, justify the coefficient evaluator from the tree or forest decomposition, evaluate the chosen slice, and prove it has a nonreal root or fails to split over the reals. For a reciprocal quartic it is enough to derive its actual coefficients, show it has positive degree and no real zero using the discriminant identity, and connect that statement to the original conjecture. Keep large searches outside Lean. Check the small witness inside it. Run `lake build` from a fresh clone, archive the theorem name and axiom report, and use no placeholders or custom axioms for the result. If Lean only verifies the sign for a supplied polynomial, say exactly that. The link from the tree definition to those coefficients is part of a formal disproof.

## 6. Publish the entire reproducible project

Create a public GitHub repository under `therealamitp` named `lin-ma-schett-search`, or continue the existing repository if it is this project. If the name belongs to unrelated work, choose an available descriptive slug under the same account. Publish research commits as the work progresses. Include the exact copy of this prompt, source references with versions, the two coefficient engines, a standalone verifier, finite controls, Lean project, tests, environment pins, coverage manifests, witness data, and concise mathematical notes. Use release assets with hashes for outputs too large for ordinary Git. Include the generator and manifest for regenerable intermediate data. Save and publish finite results even when no counterexample appears.

The README should let a stranger replay the shortest decisive check from a clean clone, then reproduce a named search shard and build the Lean theorem. Distinguish the baseline, results first obtained in this run, and results reported elsewhere. Link to the exact commit and the witness. Verify the pushed commit against the remote. If publication is blocked, preserve the complete git history and an exportable bundle, state the precise blocker, and give the command that will publish it. Return the actual repository URL and commit SHA only after checking them.

## 7. Write the public result in numbers first

Draft an original post of at most 280 characters. Put the exact number on the first line, identify what it measures, state the narrow theorem it establishes, and link to the pinned proof or witness. A second post can explain how a tree-counting problem produced the number. Save both drafts in the repository.

Use this shape **only after a quartic counterexample verifies**:

> [Actual negative integer]
>
> The quartic from multiplicities [actual tuple], slice [i], has this discriminant after the substitution u = t + 1/t. It has zero real roots. Lin and Ma’s Conjecture 5.1 is false.
>
> [Pinned link]

If the outcome is finite coverage, lead with the number of cases actually checked, the exact range, the number of counterexamples, and the replay link. If you prove an infinite family, lead with the family and the quantifier. Reserve a general resolution claim for a general proof or a verified counterexample. Finish your report with the strongest exact result, the one-command replay, the Lean theorem’s precise scope, and the GitHub commit.

## Appendix. Executable size-16 pilot

This compact implementation favors a derivation that can be checked by hand. In a nonempty forest, the first root carries the smallest label present. Remove it. The remaining inventory splits uniquely between its ordered forest of children and the forest of later siblings. The parity of the number of child roots gives the removed vertex’s outdegree parity. This explains the recurrence and the omission of multinomial factors for indistinguishable labels.

Run `python -m pip install sympy==1.13.3` in a fresh virtual environment, then `python pilot.py`. Each output row gives the label count, compositions checked, nonzero slices checked, and failures.

```python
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
```
