import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s162 : all 24 2 1 (pf 24 20 1 (good 200 cert)) = true := by decide +kernel
theorem s163 : all 24 3 1 (pf 24 19 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
