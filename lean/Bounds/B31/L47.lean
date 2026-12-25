import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s2281 : all 29 2 2 (pl (pf 30 23 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2283 : all 29 3 2 (pl (pf 30 22 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2285 : all 29 4 2 (pl (pf 30 21 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2286 : all 29 2 1 (pf 29 2 1 (pf 30 21 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2288 : all 30 7 1 (pf 30 20 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s2289 : all 29 6 2 (pl (pf 30 19 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2290 : all 29 2 1 (pf 29 4 1 (pf 30 19 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2291 : all 29 3 1 (pf 29 3 1 (pf 30 19 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2292 : all 29 4 1 (pf 29 2 1 (pf 30 19 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2294 : all 30 9 1 (pf 30 18 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s2295 : all 29 8 2 (pl (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2296 : all 29 2 1 (pf 29 6 1 (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2297 : all 29 3 1 (pf 29 5 1 (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2298 : all 29 4 1 (pf 29 4 1 (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2299 : all 29 5 1 (pf 29 3 1 (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s2300 : all 29 6 1 (pf 29 2 1 (pf 30 17 1 (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound31
