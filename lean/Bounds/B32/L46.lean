import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s4273 : all 31 2 1 (pf 31 26 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s4274 : all 31 3 1 (pf 31 25 1 (pl (good 500 cert))) = true := by decide +kernel
end BLC.Bound32
