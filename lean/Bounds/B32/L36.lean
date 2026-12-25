import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s3350 : all 30 2 1 (pf 30 25 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s3351 : all 30 3 1 (pf 30 24 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s3352 : all 29 2 2 (pl (pf 30 23 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3354 : all 29 3 2 (pl (pf 30 22 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3356 : all 29 4 2 (pl (pf 30 21 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3357 : all 29 2 1 (pf 29 2 1 (pf 30 21 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3359 : all 30 7 1 (pf 30 20 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s3360 : all 29 6 2 (pl (pf 30 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3361 : all 29 2 1 (pf 29 4 1 (pf 30 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3362 : all 29 3 1 (pf 29 3 1 (pf 30 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3363 : all 29 4 1 (pf 29 2 1 (pf 30 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3365 : all 30 9 1 (pf 30 18 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s3366 : all 29 8 2 (pl (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3367 : all 29 2 1 (pf 29 6 1 (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3368 : all 29 3 1 (pf 29 5 1 (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3369 : all 29 4 1 (pf 29 4 1 (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3370 : all 29 5 1 (pf 29 3 1 (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s3371 : all 29 6 1 (pf 29 2 1 (pf 30 17 1 (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound32
