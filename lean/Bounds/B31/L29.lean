import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1395 : all 28 2 2 (pl (pf 29 23 1 (good 200 cert))) = true := by decide +kernel
theorem s1397 : all 28 3 2 (pl (pf 29 22 1 (good 200 cert))) = true := by decide +kernel
theorem s1399 : all 28 4 2 (pl (pf 29 21 1 (good 200 cert))) = true := by decide +kernel
theorem s1400 : all 28 2 1 (pf 28 2 1 (pf 29 21 1 (good 200 cert))) = true := by decide +kernel
theorem s1402 : all 29 7 1 (pf 29 20 1 (good 200 cert)) = true := by decide +kernel
theorem s1403 : all 28 6 2 (pl (pf 29 19 1 (good 200 cert))) = true := by decide +kernel
theorem s1404 : all 28 2 1 (pf 28 4 1 (pf 29 19 1 (good 200 cert))) = true := by decide +kernel
theorem s1405 : all 28 3 1 (pf 28 3 1 (pf 29 19 1 (good 200 cert))) = true := by decide +kernel
theorem s1406 : all 28 4 1 (pf 28 2 1 (pf 29 19 1 (good 200 cert))) = true := by decide +kernel
theorem s1408 : all 29 9 1 (pf 29 18 1 (good 200 cert)) = true := by decide +kernel
theorem s1409 : all 28 8 2 (pl (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
theorem s1410 : all 28 2 1 (pf 28 6 1 (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
theorem s1411 : all 28 3 1 (pf 28 5 1 (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
theorem s1412 : all 28 4 1 (pf 28 4 1 (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
theorem s1413 : all 28 5 1 (pf 28 3 1 (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
theorem s1414 : all 28 6 1 (pf 28 2 1 (pf 29 17 1 (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
