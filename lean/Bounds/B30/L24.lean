import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s671 : all 27 2 2 (pf 27 22 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s672 : all 27 3 2 (pf 27 21 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s673 : all 26 2 3 (pl (pf 27 20 2 (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound30
