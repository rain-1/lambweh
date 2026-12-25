import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s2115 : all 29 2 2 (pf 29 23 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2116 : all 29 3 2 (pf 29 22 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2117 : all 28 2 3 (pl (pf 29 21 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound31
