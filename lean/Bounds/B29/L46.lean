import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s808 : all 28 2 1 (pf 28 23 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s809 : all 28 3 1 (pf 28 22 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound29
