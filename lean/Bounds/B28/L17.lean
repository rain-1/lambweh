import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s210 : all 23 13 3 (pf 23 6 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s211 : all 23 14 3 (pf 23 5 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s212 : all 23 15 3 (pf 23 4 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s213 : all 23 16 3 (pf 23 3 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s214 : all 23 17 3 (pf 23 2 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s216 : all 24 2 2 (pf 24 19 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s217 : all 24 3 2 (pf 24 18 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s218 : all 24 4 2 (pf 24 17 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s219 : all 24 5 2 (pf 24 16 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound28
