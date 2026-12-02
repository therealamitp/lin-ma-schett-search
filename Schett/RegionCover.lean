import Schett.Signs
import Mathlib.Tactic.Linarith

namespace Schett

theorem Regions.covers {a b c h : ℝ} (cert : Regions a b c h) (D L : Nat)
    (hd : 4 ≤ D) (hl : 3 ≤ L) (he : L ≤ D+4) : signs D L a b c h := by
  have hd' : (4:ℝ) ≤ D := by exact_mod_cast hd
  have he' : (L:ℝ) ≤ D+4 := by exact_mod_cast he
  by_cases high : 8 ≤ L
  · have high' : (8:ℝ) ≤ L := by exact_mod_cast high
    have H := cert.2 ((D:ℝ)-(L:ℝ)+4) ((L:ℝ)-8) (by linarith) (by linarith)
    convert H using 1 <;> ring
  · have H := cert.1 ((D:ℝ)-4) (by linarith)
    have eq : (D:ℝ)-4+4 = D := by ring
    rw [eq] at H
    have cases : L=3 ∨ L=4 ∨ L=5 ∨ L=6 ∨ L=7 := by omega
    rcases cases with rfl | rfl | rfl | rfl | rfl
    · exact H.1
    · exact H.2.1
    · exact H.2.2.1
    · exact H.2.2.2.1
    · exact H.2.2.2.2

end Schett
