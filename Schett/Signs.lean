import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace Schett

/-- Coefficient function for the polynomial w f(w). -/
def shift (f : Nat → ℝ) : Nat → ℝ
  | 0 => 0
  | n+1 => f n

/-- Compute the two coefficients of the Jacobi tail by the three recurrence
substitutions in Section 3. The result at i is ([w^i]A,[w^i]B). -/
noncomputable def tail (d l a b c h : ℝ) (i : Nat) : ℝ × ℝ :=
  let t0 : Nat → ℝ := fun j => match j with
    | 3 => 1 | 1 => 3*l-2-a*(l-1)*(l-2)/4 | _ => 0
  let t1 : Nat → ℝ := fun j => match j with
    | 2 => -(d+1)*b/2 | 0 => -(d+1)*(b*l-c*l*(l-1)/4)/2 | _ => 0
  let t2 : Nat → ℝ := fun j => if j=1 then h*(d+1)*(d+2)/4 else 0
  let u0 : Nat → ℝ := fun j => match j with
    | 2 => -(3+a/2)*(l-2) | 0 => a*l*(l-1)*(l-2)/4-(3+a/2)*(l-2)*l
    | _ => 0
  let u1 : Nat → ℝ := fun j => if j=1 then (b+c/4)*(d+1)*(l-1) else 0
  let u2 : Nat → ℝ := fun j => if j=0 then -h*(d+1)*(d+2)*l/4 else 0
  let c0 := t0
  let c1 := fun j => (2*u0 j + 3*t1 j)*d/2 + shift c0 j
  let c2 := fun j => (-5*t0 j + 2*u1 j + 5*t2 j)*d*(d-1)/4
      - (d-1)*(d+2*l)/4*c0 j + shift c1 j
  let c3 := fun j => (-t1 j + 2*u2 j)*d*(d-1)*(d-2)/8
      - (d-2)*(d-1+2*l)/4*c1 j + shift c2 j
  let c4 := fun j => 3*t2 j*d*(d-1)*(d-2)*(d-3)/16
      - (d-3)*(d-2+2*l)/4*c2 j
  (c3 i, -c4 i)

/-- Positivity conditions for the poles and the separating point T. -/
def signs (d l a b c h : ℝ) : Prop :=
  let cf := tail d l a b c h
  let a0 := (cf 0).1
  let a2 := (cf 2).1
  let a4 := (cf 4).1
  let b1 := (cf 1).2
  let b3 := (cf 3).2
  let b5 := (cf 5).2
  let t := 2*(d+l)
  let av := ((t^2+a4)*t^2+a2)*t^2+a0
  let bv := ((b5*t^2+b3)*t^2+b1)*t
  let slope := b3^2-b5*b1-a4*b3*b5+a2*b5^2
  let offset := b3*b1-a4*b1*b5+a0*b5^2
  0 < -bv ∧ 0 < bv-(d+l)*av ∧ 0 < -a0 ∧ 0 < b1 ∧ 0 < -b3 ∧ 0 < b5 ∧
    0 < -b3*offset+b1*slope ∧ 0 < -b3*offset+2*b1*slope

macro "prove_schett_signs" : tactic =>
  `(tactic|
    (unfold signs
     dsimp [tail, shift]
     repeat' apply And.intro
     all_goals (ring_nf; positivity)))

/-- Exact parameter cover for D ≥ 4, L ≥ 3, L ≤ D+4. -/
def Regions (a b c h : ℝ) : Prop :=
  (∀ x : ℝ, 0 ≤ x →
    signs (x+4) 3 a b c h ∧ signs (x+4) 4 a b c h ∧
    signs (x+4) 5 a b c h ∧ signs (x+4) 6 a b c h ∧ signs (x+4) 7 a b c h) ∧
  (∀ x y : ℝ, 0 ≤ x → 0 ≤ y → signs (x+y+4) (y+8) a b c h)

macro "prove_schett_regions" : tactic =>
  `(tactic|
    (constructor
     · intro x hx
       refine ⟨?_, ?_, ?_, ?_, ?_⟩
       all_goals prove_schett_signs
     · intro x y hx hy
       prove_schett_signs))

end Schett
