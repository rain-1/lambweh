import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s19 : all 20 19 4 (good 200 cert) = true := by decide +kernel
theorem s20 : all 20 18 5 (pl (good 200 cert)) = true := by decide +kernel
theorem s21 : all 20 2 4 (pf 20 16 4 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 20 3 4 (pf 20 15 4 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 20 4 4 (pf 20 14 4 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 20 5 4 (pf 20 13 4 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 20 6 4 (pf 20 12 4 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 20 7 4 (pf 20 11 4 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
