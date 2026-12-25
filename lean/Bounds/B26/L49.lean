import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s275 : all 25 2 1 (pf 25 20 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s276 : all 25 3 1 (pf 25 19 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
