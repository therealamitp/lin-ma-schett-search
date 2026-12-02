import Schett.Signs

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Schett

theorem regionsSeed16 : Regions 132 44 240 16 := by
  prove_schett_regions

end Schett
