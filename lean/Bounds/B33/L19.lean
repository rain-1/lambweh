import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s3210 : all 30 2 1 (pf 30 26 1 (good 500 cert)) = true := by decide +kernel
theorem s3211 : all 30 3 1 (pf 30 25 1 (good 500 cert)) = true := by decide +kernel
theorem s3212 : all 29 2 2 (pl (pf 30 24 1 (good 500 cert))) = true := by decide +kernel
theorem s3214 : all 29 3 2 (pl (pf 30 23 1 (good 500 cert))) = true := by decide +kernel
theorem s3216 : all 28 2 3 (pl (pl (pf 30 22 1 (good 500 cert)))) = true := by decide +kernel
theorem s3218 : all 29 2 1 (pf 29 2 1 (pf 30 22 1 (good 500 cert))) = true := by decide +kernel
theorem s3220 : all 30 7 1 (pf 30 21 1 (good 500 cert)) = true := by decide +kernel
theorem s3221 : all 30 20 1 (pa (.lam (.lam (.var 2))) (good 500 cert)) = true := by decide +kernel
theorem s3222 : all 27 2 4 (pl (pl (pl (pf 30 20 1 (good 500 cert))))) = true := by decide +kernel
theorem s3224 : all 28 2 2 (pf 28 2 2 (pl (pf 30 20 1 (good 500 cert)))) = true := by decide +kernel
theorem s3226 : all 29 2 1 (pf 29 4 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s3227 : all 29 3 1 (pf 29 3 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s3228 : all 29 4 1 (pf 29 2 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s3230 : all 29 7 2 (pl (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s3231 : all 29 2 1 (pf 29 5 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s3232 : all 29 3 1 (pf 29 4 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s3233 : all 29 4 1 (pf 29 3 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s3234 : all 29 5 1 (pf 29 2 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s3236 : all 28 6 3 (pl (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s3237 : all 28 2 2 (pf 28 4 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s3238 : all 28 3 2 (pf 28 3 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s3239 : all 28 4 2 (pf 28 2 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s3241 : all 29 2 1 (pf 29 6 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s3242 : all 29 3 1 (pf 29 5 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s3243 : all 29 4 1 (pf 29 4 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s3244 : all 29 5 1 (pf 29 3 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
end BLC.Bound33
