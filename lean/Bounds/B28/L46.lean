import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s535 : all 27 2 1 (pf 27 22 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s536 : all 27 3 1 (pf 27 21 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound28
