import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s7041 : all 31 2 2 (pf 31 25 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s7042 : all 31 3 2 (pf 31 24 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s7043 : all 30 2 3 (pl (pf 31 23 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
end BLC.Bound33
