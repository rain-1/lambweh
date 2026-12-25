import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s273 : all 24 18 2 (pf 24 2 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound26
