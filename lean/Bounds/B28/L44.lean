import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s512 : all 26 15 2 (pf 26 7 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s513 : all 26 16 2 (pf 26 6 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s514 : all 26 17 2 (pf 26 5 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s515 : all 26 18 2 (pf 26 4 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s516 : all 26 19 2 (pf 26 3 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound28
