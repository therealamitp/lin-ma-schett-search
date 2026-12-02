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

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem counts01 : matchesSeed [6] (24, 8, 38, 3) = true := by decide +kernel
private theorem counts02 : matchesSeed [1, 5] (24, 8, 38, 3) = true := by decide +kernel
private theorem counts03 : matchesSeed [2, 4] (31, 11, 56, 5) = true := by decide +kernel
private theorem counts04 : matchesSeed [1, 1, 4] (31, 11, 56, 5) = true := by decide +kernel
private theorem counts05 : matchesSeed [3, 3] (45, 14, 74, 6) = true := by decide +kernel
private theorem counts06 : matchesSeed [1, 2, 3] (45, 14, 74, 6) = true := by decide +kernel
private theorem counts07 : matchesSeed [2, 1, 3] (52, 17, 92, 8) = true := by decide +kernel
private theorem counts08 : matchesSeed [1, 1, 1, 3] (52, 17, 92, 8) = true := by decide +kernel
private theorem counts09 : matchesSeed [4, 2] (52, 18, 84, 6) = true := by decide +kernel
private theorem counts10 : matchesSeed [1, 3, 2] (52, 18, 84, 6) = true := by decide +kernel
private theorem counts11 : matchesSeed [2, 2, 2] (65, 23, 112, 9) = true := by decide +kernel
private theorem counts12 : matchesSeed [1, 1, 2, 2] (65, 23, 112, 9) = true := by decide +kernel
private theorem counts13 : matchesSeed [3, 1, 2] (75, 25, 124, 9) = true := by decide +kernel
private theorem counts14 : matchesSeed [1, 2, 1, 2] (75, 25, 124, 9) = true := by decide +kernel
private theorem counts15 : matchesSeed [2, 1, 1, 2] (88, 30, 152, 12) = true := by decide +kernel
private theorem counts16 : matchesSeed [1, 1, 1, 1, 2] (88, 30, 152, 12) = true := by decide +kernel
private theorem counts17 : matchesSeed [5, 1] (47, 15, 80, 5) = true := by decide +kernel
private theorem counts18 : matchesSeed [1, 4, 1] (47, 15, 80, 5) = true := by decide +kernel
private theorem counts19 : matchesSeed [2, 3, 1] (60, 20, 112, 8) = true := by decide +kernel
private theorem counts20 : matchesSeed [1, 1, 3, 1] (60, 20, 112, 8) = true := by decide +kernel
private theorem counts21 : matchesSeed [3, 2, 1] (79, 25, 136, 9) = true := by decide +kernel
private theorem counts22 : matchesSeed [1, 2, 2, 1] (79, 25, 136, 9) = true := by decide +kernel
private theorem counts23 : matchesSeed [2, 1, 2, 1] (92, 30, 168, 12) = true := by decide +kernel
private theorem counts24 : matchesSeed [1, 1, 1, 2, 1] (92, 30, 168, 12) = true := by decide +kernel
private theorem counts25 : matchesSeed [4, 1, 1] (78, 26, 136, 8) = true := by decide +kernel
private theorem counts26 : matchesSeed [1, 3, 1, 1] (78, 26, 136, 8) = true := by decide +kernel
private theorem counts27 : matchesSeed [2, 2, 1, 1] (98, 33, 180, 12) = true := by decide +kernel
private theorem counts28 : matchesSeed [1, 1, 2, 1, 1] (98, 33, 180, 12) = true := by decide +kernel
private theorem counts29 : matchesSeed [3, 1, 1, 1] (112, 37, 196, 12) = true := by decide +kernel
private theorem counts30 : matchesSeed [1, 2, 1, 1, 1] (112, 37, 196, 12) = true := by decide +kernel
private theorem counts31 : matchesSeed [2, 1, 1, 1, 1] (132, 44, 240, 16) = true := by decide +kernel
private theorem counts32 : matchesSeed [1, 1, 1, 1, 1, 1] (132, 44, 240, 16) = true := by decide +kernel

theorem allSixSeedCounts : prefixData.all (fun (p,θ) => matchesSeed p θ) = true := by
  simp only [prefixData, List.all_cons, List.all_nil, Bool.and_self, counts01, counts02, counts03, counts04, counts05, counts06, counts07, counts08, counts09, counts10, counts11, counts12, counts13, counts14, counts15, counts16, counts17, counts18, counts19, counts20, counts21, counts22, counts23, counts24, counts25, counts26, counts27, counts28, counts29, counts30, counts31, counts32]

end Schett
