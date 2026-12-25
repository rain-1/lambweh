import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s577 : all 25 19 4 (pf 25 2 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s579 : all 26 2 3 (pf 26 21 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s580 : all 26 3 3 (pf 26 20 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s581 : all 26 19 3 (pa (.var 2) (pl (good 200 cert))) = true := by decide +kernel
theorem s582 : all 25 2 4 (pl (pf 26 19 3 (pl (good 200 cert)))) = true := by decide +kernel
theorem s584 : all 26 5 3 (pf 26 18 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s585 : all 26 6 3 (pf 26 17 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s586 : all 26 7 3 (pf 26 16 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s587 : all 26 8 3 (pf 26 15 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s588 : all 26 9 3 (pf 26 14 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s589 : all 26 10 3 (pf 26 13 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s590 : all 26 11 3 (pf 26 12 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s591 : all 26 12 3 (pf 26 11 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s592 : all 26 13 3 (pf 26 10 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s593 : all 26 14 3 (pf 26 9 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
