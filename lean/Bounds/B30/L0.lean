import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s0 : all 1 0 15 (good 200 cert) = true := by decide +kernel
theorem s1 : all 2 1 14 (good 200 cert) = true := by decide +kernel
theorem s2 : all 3 2 14 (good 200 cert) = true := by decide +kernel
theorem s3 : all 4 3 13 (good 200 cert) = true := by decide +kernel
theorem s4 : all 5 4 13 (good 200 cert) = true := by decide +kernel
theorem s5 : all 6 5 12 (good 200 cert) = true := by decide +kernel
theorem s6 : all 7 6 12 (good 200 cert) = true := by decide +kernel
theorem s7 : all 8 7 11 (good 200 cert) = true := by decide +kernel
theorem s8 : all 9 8 11 (good 200 cert) = true := by decide +kernel
theorem s9 : all 10 9 10 (good 200 cert) = true := by decide +kernel
theorem s10 : all 11 10 10 (good 200 cert) = true := by decide +kernel
theorem s11 : all 12 11 9 (good 200 cert) = true := by decide +kernel
theorem s12 : all 13 12 9 (good 200 cert) = true := by decide +kernel
theorem s13 : all 14 13 8 (good 200 cert) = true := by decide +kernel
theorem s14 : all 15 14 8 (good 200 cert) = true := by decide +kernel
theorem s15 : all 16 15 7 (good 200 cert) = true := by decide +kernel
theorem s16 : all 17 16 7 (good 200 cert) = true := by decide +kernel
theorem s17 : all 18 17 6 (good 200 cert) = true := by decide +kernel
theorem s18 : all 19 18 6 (good 200 cert) = true := by decide +kernel
theorem s19 : all 20 19 5 (good 200 cert) = true := by decide +kernel
theorem s20 : all 20 18 6 (pl (good 200 cert)) = true := by decide +kernel
theorem s21 : all 20 2 5 (pf 20 16 5 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 20 3 5 (pf 20 15 5 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 20 4 5 (pf 20 14 5 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 20 5 5 (pf 20 13 5 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 20 6 5 (pf 20 12 5 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 20 7 5 (pf 20 11 5 (good 200 cert)) = true := by decide +kernel
theorem s27 : all 20 8 5 (pf 20 10 5 (good 200 cert)) = true := by decide +kernel
theorem s28 : all 20 9 5 (pf 20 9 5 (good 200 cert)) = true := by decide +kernel
theorem s29 : all 20 10 5 (pf 20 8 5 (good 200 cert)) = true := by decide +kernel
theorem s30 : all 20 11 5 (pf 20 7 5 (good 200 cert)) = true := by decide +kernel
theorem s31 : all 20 12 5 (pf 20 6 5 (good 200 cert)) = true := by decide +kernel
theorem s32 : all 20 13 5 (pf 20 5 5 (good 200 cert)) = true := by decide +kernel
theorem s33 : all 20 14 5 (pf 20 4 5 (good 200 cert)) = true := by decide +kernel
theorem s34 : all 20 15 5 (pf 20 3 5 (good 200 cert)) = true := by decide +kernel
theorem s35 : all 20 16 5 (pf 20 2 5 (good 200 cert)) = true := by decide +kernel
theorem s37 : all 21 19 5 (pl (good 200 cert)) = true := by decide +kernel
theorem s38 : all 21 2 4 (pf 21 17 4 (good 200 cert)) = true := by decide +kernel
theorem s39 : all 21 3 4 (pf 21 16 4 (good 200 cert)) = true := by decide +kernel
theorem s40 : all 21 4 4 (pf 21 15 4 (good 200 cert)) = true := by decide +kernel
theorem s41 : all 21 5 4 (pf 21 14 4 (good 200 cert)) = true := by decide +kernel
theorem s42 : all 21 6 4 (pf 21 13 4 (good 200 cert)) = true := by decide +kernel
theorem s43 : all 21 7 4 (pf 21 12 4 (good 200 cert)) = true := by decide +kernel
theorem s44 : all 21 8 4 (pf 21 11 4 (good 200 cert)) = true := by decide +kernel
theorem s45 : all 21 9 4 (pf 21 10 4 (good 200 cert)) = true := by decide +kernel
theorem s46 : all 21 10 4 (pf 21 9 4 (good 200 cert)) = true := by decide +kernel
theorem s47 : all 21 11 4 (pf 21 8 4 (good 200 cert)) = true := by decide +kernel
end BLC.Bound30
