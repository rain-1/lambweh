import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s631 : all 25 16 4 (pf 25 4 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s632 : all 25 17 4 (pf 25 3 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s633 : all 25 18 4 (pf 25 2 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s635 : all 26 2 3 (pf 26 20 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s636 : all 26 3 3 (pf 26 19 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s637 : all 26 4 3 (pf 26 18 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s638 : all 26 5 3 (pf 26 17 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s639 : all 26 6 3 (pf 26 16 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s640 : all 26 7 3 (pf 26 15 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s641 : all 26 8 3 (pf 26 14 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s642 : all 26 9 3 (pf 26 13 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s643 : all 26 10 3 (pf 26 12 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s644 : all 26 11 3 (pf 26 11 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound30
