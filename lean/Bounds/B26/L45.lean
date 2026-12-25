import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s257 : all 24 2 2 (pf 24 18 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s258 : all 24 3 2 (pf 24 17 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s259 : all 24 4 2 (pf 24 16 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound26
