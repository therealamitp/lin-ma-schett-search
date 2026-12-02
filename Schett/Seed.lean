import Std

namespace Schett

/-- First child / next sibling encoding, with an integer label on each node. -/
inductive Forest where
  | nil
  | cons (label : Nat) (children siblings : Forest)
  deriving DecidableEq, Repr, BEq

def containsLabel (k : Nat) : Forest → Bool
  | .nil => false
  | .cons a c s => a == k || containsLabel k c || containsLabel k s

/-- Insert the last preorder occurrence of the greatest label. It must be
a leaf and its parent's last child. The inverse removes this unique leaf. -/
def attach (k : Nat) : Forest → List Forest
  | .nil => [.cons k .nil .nil]
  | .cons a c s =>
    (if containsLabel k s then [] else
      (attach k c).map (fun u => .cons a u s)) ++
    (attach k s).map (fun u => .cons a c u)

def grow (labels : List Nat) : List Forest :=
  labels.foldl (fun fs k => fs.flatMap (attach k)) [.nil]

def roots : Forest → Nat
  | .nil => 0
  | .cons _ _ s => 1 + roots s

/-- Count even-degree vertices on even and odd levels; the external zero root
is included by wrapping its child forest before counting. -/
def tally (evenLevel : Bool) : Forest → Nat × Nat
  | .nil => (0,0)
  | .cons _ c s =>
    let (a,b) := tally (!evenLevel) c
    let (d,e) := tally evenLevel s
    let contributes := roots c % 2 == 0
    (a+d+(if evenLevel && contributes then 1 else 0),
     b+e+(if !evenLevel && contributes then 1 else 0))

def seedTallies : List (Nat × Nat) :=
  (grow [1,1,2,2,3,3]).map (fun children => tally true (.cons 0 children .nil))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed222 :
    seedTallies.length = 360 ∧
    ([(5,2),(5,0),(3,4),(3,2),(3,0),(1,4),(1,2),(1,6),(1,0)].map
      (fun p => seedTallies.count p)) = [9,9,23,158,23,68,68,1,1] := by
  decide

end Schett
