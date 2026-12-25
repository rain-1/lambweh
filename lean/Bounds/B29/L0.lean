import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s0 : all 1 0 14 (good 200 cert) = true := by decide +kernel
theorem s1 : all 2 1 14 (good 200 cert) = true := by decide +kernel
theorem s2 : all 3 2 13 (good 200 cert) = true := by decide +kernel
theorem s3 : all 4 3 13 (good 200 cert) = true := by decide +kernel
theorem s4 : all 5 4 12 (good 200 cert) = true := by decide +kernel
theorem s5 : all 6 5 12 (good 200 cert) = true := by decide +kernel
theorem s6 : all 7 6 11 (good 200 cert) = true := by decide +kernel
theorem s7 : all 8 7 11 (good 200 cert) = true := by decide +kernel
theorem s8 : all 9 8 10 (good 200 cert) = true := by decide +kernel
theorem s9 : all 10 9 10 (good 200 cert) = true := by decide +kernel
theorem s10 : all 11 10 9 (good 200 cert) = true := by decide +kernel
theorem s11 : all 12 11 9 (good 200 cert) = true := by decide +kernel
theorem s12 : all 13 12 8 (good 200 cert) = true := by decide +kernel
theorem s13 : all 14 13 8 (good 200 cert) = true := by decide +kernel
theorem s14 : all 15 14 7 (good 200 cert) = true := by decide +kernel
theorem s15 : all 16 15 7 (good 200 cert) = true := by decide +kernel
theorem s16 : all 17 16 6 (good 200 cert) = true := by decide +kernel
theorem s17 : all 18 17 6 (good 200 cert) = true := by decide +kernel
theorem s18 : all 19 18 5 (good 200 cert) = true := by decide +kernel
theorem s19 : all 20 19 5 (good 200 cert) = true := by decide +kernel
theorem s20 : all 20 18 5 (pl (good 200 cert)) = true := by decide +kernel
theorem s21 : all 20 2 4 (pf 20 16 4 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 20 3 4 (pf 20 15 4 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 20 4 4 (pf 20 14 4 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 20 5 4 (pf 20 13 4 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 20 6 4 (pf 20 12 4 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 20 7 4 (pf 20 11 4 (good 200 cert)) = true := by decide +kernel
theorem s27 : all 20 8 4 (pf 20 10 4 (good 200 cert)) = true := by decide +kernel
theorem s28 : all 20 9 4 (pf 20 9 4 (good 200 cert)) = true := by decide +kernel
end BLC.Bound29
