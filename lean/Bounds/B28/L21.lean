import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s252 : all 25 19 1 (pf 25 4 1 (good 200 cert)) = true := by decide +kernel
theorem s253 : all 25 20 1 (pf 25 3 1 (good 200 cert)) = true := by decide +kernel
theorem s254 : all 25 21 1 (pf 25 2 1 (good 200 cert)) = true := by decide +kernel
theorem s256 : all 23 18 5 (pl (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound28
