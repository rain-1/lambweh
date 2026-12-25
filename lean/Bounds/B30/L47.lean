import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s1250 : all 28 2 2 (pl (pf 29 22 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1252 : all 29 5 1 (pf 29 21 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1253 : all 28 4 2 (pl (pf 29 20 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1254 : all 28 2 1 (pf 28 2 1 (pf 29 20 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1256 : all 29 7 1 (pf 29 19 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1257 : all 29 8 1 (pf 29 18 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1258 : all 29 9 1 (pf 29 17 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1259 : all 29 10 1 (pf 29 16 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound30
