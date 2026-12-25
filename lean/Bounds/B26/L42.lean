import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s240 : all 23 18 4 (pl (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound26
