import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s197 : all 23 16 2 (pf 23 3 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s198 : all 23 17 2 (pf 23 2 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound25
