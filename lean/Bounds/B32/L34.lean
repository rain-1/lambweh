import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s3186 : all 29 2 2 (pf 29 23 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3187 : all 29 3 2 (pf 29 22 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3188 : all 28 2 3 (pl (pf 29 21 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3190 : all 28 3 3 (pl (pf 29 20 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3192 : all 29 19 2 (pa (.lam (.var 2)) (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3193 : all 27 2 4 (pl (pl (pf 29 19 2 (pl (pl (good 500 cert)))))) = true := by decide +kernel
theorem s3195 : all 28 2 2 (pf 28 2 2 (pf 29 19 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3197 : all 29 7 2 (pf 29 18 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3198 : all 28 6 3 (pl (pf 29 17 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3199 : all 28 2 2 (pf 28 4 2 (pf 29 17 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3200 : all 28 3 2 (pf 28 3 2 (pf 29 17 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3201 : all 28 4 2 (pf 28 2 2 (pf 29 17 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
theorem s3203 : all 29 9 2 (pf 29 16 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3204 : all 29 10 2 (pf 29 15 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3205 : all 29 11 2 (pf 29 14 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3206 : all 29 12 2 (pf 29 13 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3207 : all 29 13 2 (pf 29 12 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3208 : all 29 14 2 (pf 29 11 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound32
