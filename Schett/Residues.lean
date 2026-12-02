import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace Schett

open scoped BigOperators
open Finset

/-- A positive linear term minus a sum of positive simple fractions has no
off-real zero. The sum can be empty. This is the final spectral sign test. -/
theorem separated_residues_ne_zero {ι : Type*} (s : Finset ι)
    (a r : ι → ℝ) (ha : ∀ i ∈ s, 0 ≤ a i) {m c : ℝ} (hm : 0 < m)
    (z : ℂ) (hz : z.im ≠ 0) :
    (m : ℂ) * z + (c : ℂ) - (∑ i ∈ s, (a i : ℂ) / (z - (r i : ℂ))) ≠ 0 := by
  intro heq
  have term (i) (hi : i ∈ s) :
      z.im * (((a i : ℂ) / (z - (r i : ℂ))).im) ≤ 0 := by
    have hn : z - (r i : ℂ) ≠ 0 := by
      intro h
      apply hz
      simpa using congrArg Complex.im h
    have hn' := Complex.normSq_pos.mpr hn
    rw [Complex.div_im]
    simp only [Complex.ofReal_im, Complex.ofReal_re, Complex.sub_im, sub_zero,
      zero_mul, zero_div, zero_sub, mul_neg]
    have he : 0 ≤ a i * z.im ^ 2 / Complex.normSq (z - (r i : ℂ)) :=
      div_nonneg (mul_nonneg (ha i hi) (sq_nonneg _)) hn'.le
    have eqn : z.im * (a i * z.im / Complex.normSq (z - (r i : ℂ))) =
        a i * z.im ^ 2 / Complex.normSq (z - (r i : ℂ)) := by ring
    linarith
  have hsum := Finset.sum_nonpos (s := s) (fun i hi => term i hi)
  rw [← Finset.mul_sum] at hsum
  have h := congrArg Complex.im heq
  simp only [Complex.sub_im, Complex.add_im, Complex.mul_im, Complex.ofReal_im,
    Complex.ofReal_re, zero_mul, add_zero, Complex.im_sum, Complex.zero_im] at h
  have hs : (∑ i ∈ s, (↑(a i) / (z - ↑(r i)) : ℂ).im) = m * z.im := by linarith
  rw [hs] at hsum
  nlinarith [mul_pos hm (sq_pos_of_ne_zero hz)]

/-- Positive endpoint tests for an affine remainder at the smaller squared
pole. The two endpoints are uv/(u+v) and 2uv/(u+v). -/
theorem inner_remainder_pos {u v offset slope : ℝ} (hu : 0 < u) (huv : u < v)
    (lo : 0 < (u+v)*offset+u*v*slope)
    (hi : 0 < (u+v)*offset+2*u*v*slope) : 0 < offset+u*slope := by
  have h : 0 < v*(u+v)*(offset+u*slope) := by
    nlinarith only [add_pos (mul_pos (sub_pos.mpr huv) lo) (mul_pos hu hi)]
  exact pos_of_mul_pos_right h (mul_nonneg (le_of_lt (lt_trans hu huv))
    (le_of_lt (add_pos hu (lt_trans hu huv))))

/-- The total mass of the Jacobi endpoint spectral measure is one. -/
theorem resolvent_bound {ι : Type*} (s : Finset ι) (a r : ι → ℝ)
    (ha : ∀ i ∈ s, 0 ≤ a i) (mass : ∑ i ∈ s, a i = 1)
    {T S : ℝ} (hT : S < T) (support : ∀ i ∈ s, r i ≤ S) :
    ∑ i ∈ s, a i / (T - r i) ≤ 1 / (T - S) := by
  calc
    ∑ i ∈ s, a i / (T - r i) ≤ ∑ i ∈ s, a i / (T-S) := by
      apply Finset.sum_le_sum
      intro i hi
      exact div_le_div_of_nonneg_left (ha i hi) (sub_pos.mpr hT)
        (sub_le_sub_left (support i hi) T)
    _ = _ := by rw [← Finset.sum_div, mass]

end Schett
