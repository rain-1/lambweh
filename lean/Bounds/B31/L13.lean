import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s654 : all 26 3 3 (pl (pf 27 20 2 (good 200 cert))) = true := by decide +kernel
theorem s656 : all 27 19 2 (pa (.lam (.var 2)) (good 200 cert)) = true := by decide +kernel
theorem s657 : all 25 2 4 (pl (pl (pf 27 19 2 (good 200 cert)))) = true := by decide +kernel
theorem s659 : all 26 2 2 (pf 26 2 2 (pf 27 19 2 (good 200 cert))) = true := by decide +kernel
theorem s661 : all 27 7 2 (pf 27 18 2 (good 200 cert)) = true := by decide +kernel
theorem s662 : all 26 6 3 (pl (pf 27 17 2 (good 200 cert))) = true := by decide +kernel
theorem s663 : all 26 2 2 (pf 26 4 2 (pf 27 17 2 (good 200 cert))) = true := by decide +kernel
theorem s664 : all 26 3 2 (pf 26 3 2 (pf 27 17 2 (good 200 cert))) = true := by decide +kernel
theorem s665 : all 26 4 2 (pf 26 2 2 (pf 27 17 2 (good 200 cert))) = true := by decide +kernel
theorem s667 : all 27 9 2 (pf 27 16 2 (good 200 cert)) = true := by decide +kernel
theorem s668 : all 27 10 2 (pf 27 15 2 (good 200 cert)) = true := by decide +kernel
theorem s669 : all 27 11 2 (pf 27 14 2 (good 200 cert)) = true := by decide +kernel
theorem s670 : all 27 12 2 (pf 27 13 2 (good 200 cert)) = true := by decide +kernel
theorem s671 : all 27 13 2 (pf 27 12 2 (good 200 cert)) = true := by decide +kernel
theorem s672 : all 27 14 2 (pf 27 11 2 (good 200 cert)) = true := by decide +kernel
theorem s673 : all 27 15 2 (pf 27 10 2 (good 200 cert)) = true := by decide +kernel
theorem s674 : all 27 16 2 (pf 27 9 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
