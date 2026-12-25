import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s135 : all 22 9 2 (pf 22 9 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s136 : all 22 10 2 (pf 22 8 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s137 : all 22 11 2 (pf 22 7 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s138 : all 22 12 2 (pf 22 6 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s139 : all 22 13 2 (pf 22 5 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s140 : all 22 14 2 (pf 22 4 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s141 : all 22 15 2 (pf 22 3 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound25
