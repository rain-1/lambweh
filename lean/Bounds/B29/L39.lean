import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s703 : all 28 12 0 (pf 28 14 0 (good 200 cert)) = true := by decide +kernel
theorem s704 : all 28 13 0 (pf 28 13 0 (good 200 cert)) = true := by decide +kernel
theorem s705 : all 28 14 0 (pf 28 12 0 (good 200 cert)) = true := by decide +kernel
theorem s706 : all 28 15 0 (pf 28 11 0 (good 200 cert)) = true := by decide +kernel
theorem s707 : all 28 16 0 (pf 28 10 0 (good 200 cert)) = true := by decide +kernel
theorem s708 : all 28 17 0 (pf 28 9 0 (good 200 cert)) = true := by decide +kernel
theorem s709 : all 28 18 0 (pf 28 8 0 (good 200 cert)) = true := by decide +kernel
theorem s710 : all 28 19 0 (pf 28 7 0 (good 200 cert)) = true := by decide +kernel
theorem s711 : all 28 20 0 (pf 28 6 0 (good 200 cert)) = true := by decide +kernel
theorem s712 : all 28 21 0 (pf 28 5 0 (good 200 cert)) = true := by decide +kernel
theorem s713 : all 28 22 0 (pf 28 4 0 (good 200 cert)) = true := by decide +kernel
theorem s714 : all 28 23 0 (pf 28 3 0 (good 200 cert)) = true := by decide +kernel
theorem s715 : all 28 24 0 (pf 28 2 0 (good 200 cert)) = true := by decide +kernel
theorem s717 : all 25 19 5 (pl (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s718 : all 25 2 4 (pf 25 17 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s719 : all 25 3 4 (pf 25 16 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s720 : all 25 4 4 (pf 25 15 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s721 : all 25 5 4 (pf 25 14 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
end BLC.Bound29
