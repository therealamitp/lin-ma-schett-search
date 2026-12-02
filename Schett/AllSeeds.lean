import Schett.Seed

namespace Schett

/-- Positive ordered compositions, by splitting or increasing the first part. -/
def compositions : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (compositions n).flatMap fun p =>
    match p with
    | [] => [[1]]
    | a::rest => [(1::p), ((a+1)::rest)]

def labelsFor (parts : List Nat) : List Nat :=
  parts.zipIdx.flatMap fun (k,i) => List.replicate k (i+1)

def matchesSeed (parts : List Nat) (param : Nat × Nat × Nat × Nat) : Bool :=
  let (a,b,c,h) := param
  let tallies := (grow (labelsFor parts)).map fun f => tally true (.cons 0 f .nil)
  let positions : List (Nat × Nat) := [(1,6),(1,0),(1,4),(1,2),(3,4),(3,0),(3,2),(5,2),(5,0)]
  let values := [1,1,a+3,a+3,b,b,2*b+c,h,h]
  (positions.map tallies.count == values) && (tallies.length == values.sum)

def prefixData : List (List Nat × (Nat × Nat × Nat × Nat)) :=
  [([6], (24, 8, 38, 3)),
   ([1, 5], (24, 8, 38, 3)),
   ([2, 4], (31, 11, 56, 5)),
   ([1, 1, 4], (31, 11, 56, 5)),
   ([3, 3], (45, 14, 74, 6)),
   ([1, 2, 3], (45, 14, 74, 6)),
   ([2, 1, 3], (52, 17, 92, 8)),
   ([1, 1, 1, 3], (52, 17, 92, 8)),
   ([4, 2], (52, 18, 84, 6)),
   ([1, 3, 2], (52, 18, 84, 6)),
   ([2, 2, 2], (65, 23, 112, 9)),
   ([1, 1, 2, 2], (65, 23, 112, 9)),
   ([3, 1, 2], (75, 25, 124, 9)),
   ([1, 2, 1, 2], (75, 25, 124, 9)),
   ([2, 1, 1, 2], (88, 30, 152, 12)),
   ([1, 1, 1, 1, 2], (88, 30, 152, 12)),
   ([5, 1], (47, 15, 80, 5)),
   ([1, 4, 1], (47, 15, 80, 5)),
   ([2, 3, 1], (60, 20, 112, 8)),
   ([1, 1, 3, 1], (60, 20, 112, 8)),
   ([3, 2, 1], (79, 25, 136, 9)),
   ([1, 2, 2, 1], (79, 25, 136, 9)),
   ([2, 1, 2, 1], (92, 30, 168, 12)),
   ([1, 1, 1, 2, 1], (92, 30, 168, 12)),
   ([4, 1, 1], (78, 26, 136, 8)),
   ([1, 3, 1, 1], (78, 26, 136, 8)),
   ([2, 2, 1, 1], (98, 33, 180, 12)),
   ([1, 1, 2, 1, 1], (98, 33, 180, 12)),
   ([3, 1, 1, 1], (112, 37, 196, 12)),
   ([1, 2, 1, 1, 1], (112, 37, 196, 12)),
   ([2, 1, 1, 1, 1], (132, 44, 240, 16)),
   ([1, 1, 1, 1, 1, 1], (132, 44, 240, 16))]

theorem allPrefixes : (compositions 6).length = 32 ∧
    (compositions 6).all (fun p => (prefixData.map Prod.fst).contains p) = true ∧
    prefixData.length = 32 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allSixSeedCounts : prefixData.all (fun (p,θ) => matchesSeed p θ) = true := by decide +kernel

end Schett
