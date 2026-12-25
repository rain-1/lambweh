import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s138 : all 22 12 3 (pf 22 6 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s139 : all 22 13 3 (pf 22 5 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s140 : all 22 14 3 (pf 22 4 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s141 : all 22 15 3 (pf 22 3 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s142 : all 22 16 3 (pf 22 2 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound26
