import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s499 : all 26 2 2 (pf 26 20 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s500 : all 26 3 2 (pf 26 19 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s501 : all 26 4 2 (pf 26 18 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound28
