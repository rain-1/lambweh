import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s293 : all 25 20 1 (pf 25 2 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s295 : all 26 2 0 (pf 26 22 0 (good 200 cert)) = true := by decide +kernel
theorem s296 : all 26 3 0 (pf 26 21 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
