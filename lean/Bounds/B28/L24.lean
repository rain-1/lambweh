import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s289 : all 24 18 3 (pf 24 2 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s291 : all 25 2 2 (pf 25 20 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound28
