import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s200 : all 24 2 1 (pf 24 19 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s201 : all 24 3 1 (pf 24 18 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s202 : all 24 4 1 (pf 24 17 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s203 : all 24 5 1 (pf 24 16 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s204 : all 24 6 1 (pf 24 15 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s205 : all 24 7 1 (pf 24 14 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
