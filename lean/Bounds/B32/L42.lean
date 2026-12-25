import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s3923 : all 30 2 2 (pf 30 24 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3924 : all 30 3 2 (pf 30 23 2 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s3925 : all 29 2 3 (pl (pf 30 22 2 (pl (pl (good 500 cert))))) = true := by decide +kernel
end BLC.Bound32
