import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s320 : all 24 16 4 (pf 24 4 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s321 : all 24 17 4 (pf 24 3 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s322 : all 24 18 4 (pf 24 2 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s324 : all 25 2 3 (pf 25 20 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s325 : all 25 3 3 (pf 25 19 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s326 : all 25 4 3 (pf 25 18 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s327 : all 25 5 3 (pf 25 17 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s328 : all 25 6 3 (pf 25 16 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s329 : all 25 7 3 (pf 25 15 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s330 : all 25 8 3 (pf 25 14 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s331 : all 25 9 3 (pf 25 13 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s332 : all 25 10 3 (pf 25 12 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s333 : all 25 11 3 (pf 25 11 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound30
