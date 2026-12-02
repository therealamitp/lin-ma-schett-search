import Schett.Residues
import Mathlib.Tactic.FieldSimp

namespace Schett
open scoped BigOperators

/-- One old pole under division by the separating quadratic. The variables
are complex so the identity can be used at any off-real test point. -/
theorem split_pole {z t r : ℂ} (ht : t ≠ 0) (hzr : z-r ≠ 0)
    (hzt : z-t ≠ 0) (hzmt : z+t ≠ 0) (htr : t-r ≠ 0) (hmtr : -t-r ≠ 0) :
    (1/(z-r))/((z-t)*(z+t)) =
      (1/((r-t)*(r+t)))/(z-r) + (1/(t-r))/(2*t)/(z-t)
        - (1/(-t-r))/(2*t)/(z+t) := by
  have hrt : r-t ≠ 0 := sub_ne_zero.mpr (sub_ne_zero.mp htr).symm
  have hrmt : r+t ≠ 0 := by
    intro H
    apply hmtr
    calc
      -t-r = -(r+t) := by ring
      _ = 0 := by rw [H, neg_zero]
  simp only [div_div]
  rw [div_add_div (1:ℂ) 1 (by exact mul_ne_zero (mul_ne_zero hrt hrmt) hzr)
    (by exact mul_ne_zero (mul_ne_zero htr (mul_ne_zero two_ne_zero ht)) hzt)]
  rw [div_sub_div _ 1 (by repeat' first | apply mul_ne_zero | assumption | exact two_ne_zero)
    (by repeat' first | apply mul_ne_zero | assumption | exact two_ne_zero)]
  apply (div_eq_div_iff _ _).mpr
  · ring
  all_goals repeat' first | apply mul_ne_zero | assumption | exact two_ne_zero

theorem split_cubic {z t a b : ℂ} (hzt : z-t ≠ 0) (hzmt : z+t ≠ 0) :
    (a*z^3+b*z)/((z-t)*(z+t)) =
      a*z + ((a*t^2+b)/2)/(z-t) + ((a*t^2+b)/2)/(z+t) := by
  field_simp
  ring

/-- A pole at either separator has negative residue when H(T)<0 and
H(-T)=-H(T). Every old residue also becomes negative. -/
theorem separator_signs {t value r mass : ℝ} (ht : 0<t) (hval : value<0)
    (hr : -t<r ∧ r<t) (hm : 0<mass) :
    value/(2*t)<0 ∧ mass/((r-t)*(r+t))<0 := by
  refine ⟨div_neg_of_neg_of_pos hval (by positivity), ?_⟩
  exact div_neg_of_pos_of_neg hm (mul_neg_of_neg_of_pos (by linarith [hr.2]) (by linarith [hr.1]))

end Schett
