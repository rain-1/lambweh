import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s160 : all 23 18 3 (pf 23 2 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s162 : all 24 2 2 (pf 24 20 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
