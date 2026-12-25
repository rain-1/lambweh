import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s417 : all 25 18 3 (pf 25 4 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s418 : all 25 19 3 (pf 25 3 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s419 : all 24 18 4 (pl (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s420 : all 24 2 3 (pf 24 16 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s421 : all 24 3 3 (pf 24 15 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s422 : all 24 4 3 (pf 24 14 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s423 : all 24 5 3 (pf 24 13 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s424 : all 24 6 3 (pf 24 12 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s425 : all 24 7 3 (pf 24 11 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s426 : all 24 8 3 (pf 24 10 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s427 : all 24 9 3 (pf 24 9 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s428 : all 24 10 3 (pf 24 8 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s429 : all 24 11 3 (pf 24 7 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s430 : all 24 12 3 (pf 24 6 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s431 : all 24 13 3 (pf 24 5 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s432 : all 24 14 3 (pf 24 4 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s433 : all 24 15 3 (pf 24 3 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s434 : all 24 16 3 (pf 24 2 3 (pf 25 2 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s437 : all 26 2 2 (pf 26 22 2 (good 200 cert)) = true := by decide +kernel
theorem s438 : all 26 3 2 (pf 26 21 2 (good 200 cert)) = true := by decide +kernel
theorem s439 : all 25 2 3 (pl (pf 26 20 2 (good 200 cert))) = true := by decide +kernel
theorem s441 : all 26 5 2 (pf 26 19 2 (good 200 cert)) = true := by decide +kernel
theorem s442 : all 26 6 2 (pf 26 18 2 (good 200 cert)) = true := by decide +kernel
theorem s443 : all 26 7 2 (pf 26 17 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
