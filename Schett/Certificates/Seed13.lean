import Schett.Signs

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schett

theorem regionsSeed13 : Regions 92 30 168 12 := by
  prove_schett_regions

end Schett
