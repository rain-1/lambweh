import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s128 : all 22 2 3 (pf 22 16 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s129 : all 22 3 3 (pf 22 15 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s130 : all 22 4 3 (pf 22 14 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s131 : all 22 5 3 (pf 22 13 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s132 : all 22 6 3 (pf 22 12 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s133 : all 22 7 3 (pf 22 11 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s134 : all 22 8 3 (pf 22 10 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s135 : all 22 9 3 (pf 22 9 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s136 : all 22 10 3 (pf 22 8 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s137 : all 22 11 3 (pf 22 7 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound26
