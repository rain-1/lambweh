import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s754 : all 27 2 2 (pf 27 21 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s755 : all 27 3 2 (pf 27 20 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s756 : all 27 4 2 (pf 27 19 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound29
