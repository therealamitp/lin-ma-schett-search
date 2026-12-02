# Real roots of multiset Schett polynomials

**Every ordered six-element prefix followed by an arbitrary positive final block has only real nonpositive zeros in each nonzero reduced slice.** This gives a computer-assisted proof for all 32 prefix compositions and every final multiplicity K≥1, including (2,2,2,K). A separate exhaustive search found zero counterexamples among **10,136,235 nonzero slices** from all **1,048,575 ordered compositions** of sizes 1 through 20. The unrestricted conjecture remains open.

[Read the six-prefix proof](docs/six-prefix-proof.md) · [Inspect the certificate](results/six-prefix.json) · [Check the enumeration](docs/enumeration.md)

Prefix size counts labeled elements in addition to the zero root. Schubr's edition 2 covers all prefixes with at most five elements, arbitrary final block, and reports a stronger joint-stability computation for all multisets through size 15. We use that note's angular insertion and preservation lemmas. The calculation here extends its blanket prefix-size conclusion to six. [Schubr, edition 2, published December 2, 2026](https://doi.org/10.5281/zenodo.24734043) · [Lin and Ma, Conjecture 5.1](https://arxiv.org/pdf/2104.10539)

## Replay

From the repository root, with Python 3.8 or later and pip:

```sh
python3 -m pip install -r requirements.txt && python3 replay.py
```

This reconstructs the 32 tree-counting polynomials at the prefix, verifies 768 exact symbolic inequalities in six regions covering every admissible K, performs 1,184 boundary root checks, and compares 1,718 independently calculated rows. `python3 replay.py --finite` also recomputes every exhaustive manifest below and the panel through size 40. `python3 controls.py` cross-checks all three coefficient engines on 127 small inputs. `python3 pilot.py` replays the original 121 size-16 inputs.

| Total size | Ordered compositions | Nonzero slices | Failures |
|---|---:|---:|---:|
| 1 through 15 | 32,767 | 240,299 | 0 |
| 16 | 32,768 | 262,144 | 0 |
| 17 | 65,536 | 589,824 | 0 |
| 18 | 131,072 | 1,179,648 | 0 |
| 19 | 262,144 | 2,621,440 | 0 |
| 20 | 524,288 | 5,242,880 | 0 |
| **Exhaustive total** | **1,048,575** | **10,136,235** | **0** |

The size-16 extension adds 32,647 compositions and 261,176 nonzero slices beyond the supplied pilot. A separate panel at sizes 18 through 40 checks 12,204 slices for 828 compositions with zero failures. The panel overlaps the exhaustive result and is excluded from the total. All [manifests](results) include counts or proof data sufficient for replay. Search coverage beyond size 20 is partial.

The size-16 reciprocal quartic minimizing D/B² comes from (1,15), i=4. Its coefficients are [18150,591360,1552320,591360,18150], with D=239643597600 and D/B²=275073/401408. The negative value −3 belongs to a synthetic detector control.

## Lean 4

The project pins Lean 4.19.0 and mathlib at c44e0c8ee63ca166450922a373c7409c5d26b00b. With elan installed:

```sh
lake exe cache get && lake build
```

[Formal scope and axiom report](docs/formal-scope.md). The written proof connects the formal sign certificates to real-rooted tree slices using the cited angular and Jacobi results. The complete conjecture-to-trees-to-roots implication has not been formalized in Lean.

## Sources and provenance

The [original prompt and pilot](RESEARCH_PROMPT.md) are preserved. Lin and Ma's arXiv v2 appeared in 2021 and the journal paper in 2025. Zhang and Zhao's 2026 result concerns the multiset Eulerian–Narayana polynomials. The public tracker distinguishes that question from Conjecture 5.1. This repository makes a scoped, computer-assisted research claim subject to independent review. [Original journal article](https://doi.org/10.1016/j.jcta.2025.106010) · [Public tracker](https://github.com/PerAlexandersson/RealRooted/issues/1077)
