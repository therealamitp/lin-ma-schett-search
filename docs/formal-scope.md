# Lean verification

The project uses Lean 4.19.0 and the mathlib revision in lake-manifest.json. All formal proofs are kernel checked. The arithmetic certificates use ring normalization and positivity over the real numbers. The tree counts use kernel reduction on an explicit plane-forest datatype. There is no native_decide, custom axiom or admitted step in the project.

| Theorem | Statement checked |
|---|---|
| `Schett.seed222` | Starting with an empty child forest at the zero root, insert the six labels 1,1,2,2,3,3. There are 360 distinct resulting trees and their nine parity counts are the specified integers. |
| `Schett.allPrefixes`, `Schett.allSixSeedCounts` | The prefix table contains all 32 six-element compositions. Explicit leaf insertion produces the entire raw count table recorded for each prefix. |
| `Schett.sixPrefixSigns` | For each parameter tuple in the prefix table and all natural D,L with D≥4, L≥3 and L≤D+4, the eight strict inequalities in Section 4 hold over the reals. The Lean coefficient definition follows the three polynomial recurrence substitutions. |
| `Schett.inner_remainder_pos` | The two linear endpoint inequalities imply strict positivity of the remainder at the smaller squared pole. |
| `Schett.resolvent_bound` | An atomic measure of unit mass supported below S has resolvent at T>S bounded above by 1/(T−S). |
| `Schett.split_pole`, `Schett.split_cubic`, `Schett.separator_signs` | Division by the separating quadratic gives the stated partial fractions for each old pole and the cubic term, with negative residues under the required sign conditions. |
| `Schett.separated_residues_ne_zero` | A real linear function of strictly positive slope minus finitely many nonnegative simple residues at real poles cannot vanish off the real line. |

The finite low-K root checks use the exact external verifier. The written proof supplies the combinatorial completeness argument for leaf insertion, the angular identities, the Jacobi spectral-measure representation, the partial-fraction assembly and the application back to the tree slices. The Lean project has no theorem stating real-rootedness of every six-prefix tree slice from its original definition.

To print the axiom report after building, run `lake env lean Schett.lean`. The numeric seed proofs use kernel decision procedures. The proofs over the real numbers use standard Lean/mathlib foundations. The build prints the named theorem reports.

The [captured axiom output](../results/lean-axioms.txt) is from the completed kernel check. The formal theorem for all six-prefix sign conditions depends on propext, Classical.choice and Quot.sound. The 360-tree seed identity has no axiom dependencies.
