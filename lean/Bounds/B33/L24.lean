import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s4092 : all 30 2 2 (pf 30 25 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s4093 : all 30 3 2 (pf 30 24 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s4094 : all 29 2 3 (pl (pf 30 23 2 (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound33
