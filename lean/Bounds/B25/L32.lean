import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s128 : all 22 2 2 (pf 22 16 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s129 : all 22 3 2 (pf 22 15 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s130 : all 22 4 2 (pf 22 14 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s131 : all 22 5 2 (pf 22 13 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s132 : all 22 6 2 (pf 22 12 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s133 : all 22 7 2 (pf 22 11 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s134 : all 22 8 2 (pf 22 10 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound25
