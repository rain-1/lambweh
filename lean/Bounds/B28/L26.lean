import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s299 : all 25 10 2 (pf 25 12 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s300 : all 25 11 2 (pf 25 11 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s301 : all 25 12 2 (pf 25 10 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s302 : all 25 13 2 (pf 25 9 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s303 : all 25 14 2 (pf 25 8 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s304 : all 25 15 2 (pf 25 7 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s305 : all 25 16 2 (pf 25 6 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s306 : all 25 17 2 (pf 25 5 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s307 : all 25 18 2 (pf 25 4 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound28
