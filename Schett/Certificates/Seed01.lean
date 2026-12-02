import Schett.Signs

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schett

theorem regionsSeed01 : Regions 24 8 38 3 := by
  prove_schett_regions

end Schett
