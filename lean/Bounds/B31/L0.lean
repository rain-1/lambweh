import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s0 : all 1 0 15 (good 200 cert) = true := by decide +kernel
theorem s1 : all 2 1 15 (good 200 cert) = true := by decide +kernel
theorem s2 : all 3 2 14 (good 200 cert) = true := by decide +kernel
theorem s3 : all 4 3 14 (good 200 cert) = true := by decide +kernel
theorem s4 : all 5 4 13 (good 200 cert) = true := by decide +kernel
theorem s5 : all 6 5 13 (good 200 cert) = true := by decide +kernel
theorem s6 : all 7 6 12 (good 200 cert) = true := by decide +kernel
theorem s7 : all 8 7 12 (good 200 cert) = true := by decide +kernel
theorem s8 : all 9 8 11 (good 200 cert) = true := by decide +kernel
theorem s9 : all 10 9 11 (good 200 cert) = true := by decide +kernel
theorem s10 : all 11 10 10 (good 200 cert) = true := by decide +kernel
theorem s11 : all 12 11 10 (good 200 cert) = true := by decide +kernel
theorem s12 : all 13 12 9 (good 200 cert) = true := by decide +kernel
theorem s13 : all 14 13 9 (good 200 cert) = true := by decide +kernel
theorem s14 : all 15 14 8 (good 200 cert) = true := by decide +kernel
theorem s15 : all 16 15 8 (good 200 cert) = true := by decide +kernel
theorem s16 : all 17 16 7 (good 200 cert) = true := by decide +kernel
theorem s17 : all 18 17 7 (good 200 cert) = true := by decide +kernel
theorem s18 : all 19 18 6 (good 200 cert) = true := by decide +kernel
theorem s19 : all 19 17 7 (pl (good 200 cert)) = true := by decide +kernel
theorem s20 : all 19 2 6 (pf 19 15 6 (good 200 cert)) = true := by decide +kernel
theorem s21 : all 19 3 6 (pf 19 14 6 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 19 4 6 (pf 19 13 6 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 19 5 6 (pf 19 12 6 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 19 6 6 (pf 19 11 6 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 19 7 6 (pf 19 10 6 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 19 8 6 (pf 19 9 6 (good 200 cert)) = true := by decide +kernel
theorem s27 : all 19 9 6 (pf 19 8 6 (good 200 cert)) = true := by decide +kernel
theorem s28 : all 19 10 6 (pf 19 7 6 (good 200 cert)) = true := by decide +kernel
theorem s29 : all 19 11 6 (pf 19 6 6 (good 200 cert)) = true := by decide +kernel
theorem s30 : all 19 12 6 (pf 19 5 6 (good 200 cert)) = true := by decide +kernel
theorem s31 : all 19 13 6 (pf 19 4 6 (good 200 cert)) = true := by decide +kernel
theorem s32 : all 19 14 6 (pf 19 3 6 (good 200 cert)) = true := by decide +kernel
theorem s33 : all 19 15 6 (pf 19 2 6 (good 200 cert)) = true := by decide +kernel
theorem s35 : all 20 18 6 (pl (good 200 cert)) = true := by decide +kernel
theorem s36 : all 20 2 5 (pf 20 16 5 (good 200 cert)) = true := by decide +kernel
theorem s37 : all 20 3 5 (pf 20 15 5 (good 200 cert)) = true := by decide +kernel
theorem s38 : all 20 4 5 (pf 20 14 5 (good 200 cert)) = true := by decide +kernel
theorem s39 : all 20 5 5 (pf 20 13 5 (good 200 cert)) = true := by decide +kernel
theorem s40 : all 20 6 5 (pf 20 12 5 (good 200 cert)) = true := by decide +kernel
theorem s41 : all 20 7 5 (pf 20 11 5 (good 200 cert)) = true := by decide +kernel
theorem s42 : all 20 8 5 (pf 20 10 5 (good 200 cert)) = true := by decide +kernel
theorem s43 : all 20 9 5 (pf 20 9 5 (good 200 cert)) = true := by decide +kernel
theorem s44 : all 20 10 5 (pf 20 8 5 (good 200 cert)) = true := by decide +kernel
theorem s45 : all 20 11 5 (pf 20 7 5 (good 200 cert)) = true := by decide +kernel
theorem s46 : all 20 12 5 (pf 20 6 5 (good 200 cert)) = true := by decide +kernel
theorem s47 : all 20 13 5 (pf 20 5 5 (good 200 cert)) = true := by decide +kernel
theorem s48 : all 20 14 5 (pf 20 4 5 (good 200 cert)) = true := by decide +kernel
theorem s49 : all 20 15 5 (pf 20 3 5 (good 200 cert)) = true := by decide +kernel
theorem s50 : all 20 16 5 (pf 20 2 5 (good 200 cert)) = true := by decide +kernel
theorem s52 : all 20 17 7 (pl (pl (good 200 cert))) = true := by decide +kernel
theorem s53 : all 20 2 6 (pf 20 15 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s54 : all 20 3 6 (pf 20 14 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s55 : all 20 4 6 (pf 20 13 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s56 : all 20 5 6 (pf 20 12 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s57 : all 20 6 6 (pf 20 11 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s58 : all 20 7 6 (pf 20 10 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s59 : all 20 8 6 (pf 20 9 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s60 : all 20 9 6 (pf 20 8 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s61 : all 20 10 6 (pf 20 7 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s62 : all 20 11 6 (pf 20 6 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s63 : all 20 12 6 (pf 20 5 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s64 : all 20 13 6 (pf 20 4 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s65 : all 20 14 6 (pf 20 3 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s66 : all 20 15 6 (pf 20 2 6 (pl (good 200 cert))) = true := by decide +kernel
theorem s68 : all 21 2 5 (pf 21 17 5 (good 200 cert)) = true := by decide +kernel
theorem s69 : all 21 3 5 (pf 21 16 5 (good 200 cert)) = true := by decide +kernel
theorem s70 : all 21 4 5 (pf 21 15 5 (good 200 cert)) = true := by decide +kernel
theorem s71 : all 21 5 5 (pf 21 14 5 (good 200 cert)) = true := by decide +kernel
theorem s72 : all 21 6 5 (pf 21 13 5 (good 200 cert)) = true := by decide +kernel
theorem s73 : all 21 7 5 (pf 21 12 5 (good 200 cert)) = true := by decide +kernel
theorem s74 : all 21 8 5 (pf 21 11 5 (good 200 cert)) = true := by decide +kernel
theorem s75 : all 21 9 5 (pf 21 10 5 (good 200 cert)) = true := by decide +kernel
theorem s76 : all 21 10 5 (pf 21 9 5 (good 200 cert)) = true := by decide +kernel
theorem s77 : all 21 11 5 (pf 21 8 5 (good 200 cert)) = true := by decide +kernel
theorem s78 : all 21 12 5 (pf 21 7 5 (good 200 cert)) = true := by decide +kernel
theorem s79 : all 21 13 5 (pf 21 6 5 (good 200 cert)) = true := by decide +kernel
theorem s80 : all 21 14 5 (pf 21 5 5 (good 200 cert)) = true := by decide +kernel
theorem s81 : all 21 15 5 (pf 21 4 5 (good 200 cert)) = true := by decide +kernel
theorem s82 : all 21 16 5 (pf 21 3 5 (good 200 cert)) = true := by decide +kernel
theorem s83 : all 21 17 5 (pf 21 2 5 (good 200 cert)) = true := by decide +kernel
theorem s85 : all 21 18 6 (pl (pl (good 200 cert))) = true := by decide +kernel
theorem s86 : all 21 2 5 (pf 21 16 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s87 : all 21 3 5 (pf 21 15 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s88 : all 21 4 5 (pf 21 14 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s89 : all 21 5 5 (pf 21 13 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s90 : all 21 6 5 (pf 21 12 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s91 : all 21 7 5 (pf 21 11 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s92 : all 21 8 5 (pf 21 10 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s93 : all 21 9 5 (pf 21 9 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s94 : all 21 10 5 (pf 21 8 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s95 : all 21 11 5 (pf 21 7 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s96 : all 21 12 5 (pf 21 6 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s97 : all 21 13 5 (pf 21 5 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s98 : all 21 14 5 (pf 21 4 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s99 : all 21 15 5 (pf 21 3 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s100 : all 21 16 5 (pf 21 2 5 (pl (good 200 cert))) = true := by decide +kernel
theorem s102 : all 22 2 4 (pf 22 18 4 (good 200 cert)) = true := by decide +kernel
theorem s103 : all 22 3 4 (pf 22 17 4 (good 200 cert)) = true := by decide +kernel
theorem s104 : all 22 4 4 (pf 22 16 4 (good 200 cert)) = true := by decide +kernel
theorem s105 : all 22 5 4 (pf 22 15 4 (good 200 cert)) = true := by decide +kernel
theorem s106 : all 22 6 4 (pf 22 14 4 (good 200 cert)) = true := by decide +kernel
theorem s107 : all 22 7 4 (pf 22 13 4 (good 200 cert)) = true := by decide +kernel
theorem s108 : all 22 8 4 (pf 22 12 4 (good 200 cert)) = true := by decide +kernel
theorem s109 : all 22 9 4 (pf 22 11 4 (good 200 cert)) = true := by decide +kernel
theorem s110 : all 22 10 4 (pf 22 10 4 (good 200 cert)) = true := by decide +kernel
theorem s111 : all 22 11 4 (pf 22 9 4 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
