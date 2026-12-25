import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s90 : all 22 19 3 (pl (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
