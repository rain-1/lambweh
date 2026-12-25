import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s20 : all 20 18 4 (pl (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
