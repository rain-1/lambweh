import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s70 : all 21 16 2 (pf 21 2 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s72 : all 22 2 1 (pf 22 18 1 (good 200 cert)) = true := by decide +kernel
theorem s73 : all 22 3 1 (pf 22 17 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
