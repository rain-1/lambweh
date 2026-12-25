import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1233 : all 27 3 3 (pl (pf 28 20 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1235 : all 28 19 2 (pa (.lam (.var 2)) (pl (good 200 cert))) = true := by decide +kernel
theorem s1236 : all 26 2 4 (pl (pl (pf 28 19 2 (pl (good 200 cert))))) = true := by decide +kernel
theorem s1238 : all 27 2 2 (pf 27 2 2 (pf 28 19 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1240 : all 28 7 2 (pf 28 18 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1241 : all 27 6 3 (pl (pf 28 17 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1242 : all 27 2 2 (pf 27 4 2 (pf 28 17 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1243 : all 27 3 2 (pf 27 3 2 (pf 28 17 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1244 : all 27 4 2 (pf 27 2 2 (pf 28 17 2 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1246 : all 28 9 2 (pf 28 16 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1247 : all 28 10 2 (pf 28 15 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1248 : all 28 11 2 (pf 28 14 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1249 : all 28 12 2 (pf 28 13 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1250 : all 28 13 2 (pf 28 12 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1251 : all 28 14 2 (pf 28 11 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1252 : all 28 15 2 (pf 28 10 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1253 : all 28 16 2 (pf 28 9 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
