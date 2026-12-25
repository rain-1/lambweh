import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s284 : all 24 10 4 (pf 24 11 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s285 : all 24 11 4 (pf 24 10 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s286 : all 24 12 4 (pf 24 9 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s287 : all 24 13 4 (pf 24 8 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s288 : all 24 14 4 (pf 24 7 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s289 : all 24 15 4 (pf 24 6 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s290 : all 24 16 4 (pf 24 5 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s291 : all 24 17 4 (pf 24 4 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s292 : all 24 18 4 (pf 24 3 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s293 : all 24 19 4 (pf 24 2 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s295 : all 25 2 3 (pf 25 21 3 (good 200 cert)) = true := by decide +kernel
theorem s296 : all 25 3 3 (pf 25 20 3 (good 200 cert)) = true := by decide +kernel
theorem s297 : all 25 19 3 (pa (.var 2) (good 200 cert)) = true := by decide +kernel
theorem s298 : all 24 2 4 (pl (pf 25 19 3 (good 200 cert))) = true := by decide +kernel
theorem s300 : all 25 5 3 (pf 25 18 3 (good 200 cert)) = true := by decide +kernel
theorem s301 : all 25 6 3 (pf 25 17 3 (good 200 cert)) = true := by decide +kernel
theorem s302 : all 25 7 3 (pf 25 16 3 (good 200 cert)) = true := by decide +kernel
theorem s303 : all 25 8 3 (pf 25 15 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
