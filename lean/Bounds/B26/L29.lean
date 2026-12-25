import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s160 : all 23 18 2 (pf 23 2 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
