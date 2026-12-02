import Schett.Certificates.Seed01
import Schett.Certificates.Seed02
import Schett.Certificates.Seed03
import Schett.Certificates.Seed04
import Schett.Certificates.Seed05
import Schett.Certificates.Seed06
import Schett.Certificates.Seed07
import Schett.Certificates.Seed08
import Schett.Certificates.Seed09
import Schett.Certificates.Seed10
import Schett.Certificates.Seed11
import Schett.Certificates.Seed12
import Schett.Certificates.Seed13
import Schett.Certificates.Seed14
import Schett.Certificates.Seed15
import Schett.Certificates.Seed16
import Schett.AllSeeds
import Schett.Separation

import Schett.RegionCover

namespace Schett

def signRegions (p : Nat × Nat × Nat × Nat) : Prop :=
  Regions p.1 p.2.1 p.2.2.1 p.2.2.2

theorem allRegionCertificates : ∀ p ∈ prefixData.map Prod.snd, signRegions p := by
  intro p hp
  simp only [prefixData, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact regionsSeed01
  · exact regionsSeed01
  · exact regionsSeed02
  · exact regionsSeed02
  · exact regionsSeed03
  · exact regionsSeed03
  · exact regionsSeed05
  · exact regionsSeed05
  · exact regionsSeed06
  · exact regionsSeed06
  · exact regionsSeed08
  · exact regionsSeed08
  · exact regionsSeed09
  · exact regionsSeed09
  · exact regionsSeed12
  · exact regionsSeed12
  · exact regionsSeed04
  · exact regionsSeed04
  · exact regionsSeed07
  · exact regionsSeed07
  · exact regionsSeed11
  · exact regionsSeed11
  · exact regionsSeed13
  · exact regionsSeed13
  · exact regionsSeed10
  · exact regionsSeed10
  · exact regionsSeed14
  · exact regionsSeed14
  · exact regionsSeed15
  · exact regionsSeed15
  · exact regionsSeed16
  · exact regionsSeed16

theorem sixPrefixSigns (p : Nat × Nat × Nat × Nat) (hp : p ∈ prefixData.map Prod.snd)
    (D L : Nat) (hd : 4 ≤ D) (hl : 3 ≤ L) (he : L ≤ D+4) :
    signs D L p.1 p.2.1 p.2.2.1 p.2.2.2 :=
  Regions.covers (allRegionCertificates p hp) D L hd hl he

end Schett

#print axioms Schett.seed222
#print axioms Schett.separated_residues_ne_zero
#print axioms Schett.inner_remainder_pos
#print axioms Schett.resolvent_bound
#print axioms Schett.regionsSeed08
#print axioms Schett.allSixSeedCounts
#print axioms Schett.sixPrefixSigns
#print axioms Schett.split_pole
#print axioms Schett.split_cubic
#print axioms Schett.separator_signs
