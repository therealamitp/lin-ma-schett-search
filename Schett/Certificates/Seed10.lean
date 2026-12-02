import Schett.Signs

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schett

theorem regionsSeed10 : Regions 78 26 136 8 := by
  prove_schett_regions

end Schett
