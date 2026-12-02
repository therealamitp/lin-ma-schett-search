import Schett.Signs

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schett

theorem regionsSeed15 : Regions 112 37 196 12 := by
  prove_schett_regions

end Schett
