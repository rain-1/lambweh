import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s4275 : all 30 2 2 (pl (pf 31 24 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4277 : all 30 3 2 (pl (pf 31 23 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4279 : all 29 2 3 (pl (pl (pf 31 22 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4281 : all 30 2 1 (pf 30 2 1 (pf 31 22 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4283 : all 31 7 1 (pf 31 21 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s4284 : all 31 20 1 (pa (.lam (.lam (.var 2))) (pl (good 500 cert))) = true := by decide +kernel
theorem s4285 : all 28 2 4 (pl (pl (pl (pf 31 20 1 (pl (good 500 cert)))))) = true := by decide +kernel
theorem s4287 : all 29 2 2 (pf 29 2 2 (pl (pf 31 20 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4289 : all 30 2 1 (pf 30 4 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4290 : all 30 3 1 (pf 30 3 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4291 : all 30 4 1 (pf 30 2 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4293 : all 30 7 2 (pl (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4294 : all 30 2 1 (pf 30 5 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4295 : all 30 3 1 (pf 30 4 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4296 : all 30 4 1 (pf 30 3 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4297 : all 30 5 1 (pf 30 2 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4299 : all 29 6 3 (pl (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4300 : all 29 2 2 (pf 29 4 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4301 : all 29 3 2 (pf 29 3 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4302 : all 29 4 2 (pf 29 2 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s4304 : all 30 2 1 (pf 30 6 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4305 : all 30 3 1 (pf 30 5 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4306 : all 30 4 1 (pf 30 4 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4307 : all 30 5 1 (pf 30 3 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4308 : all 30 6 1 (pf 30 2 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4310 : all 30 9 2 (pl (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4311 : all 30 2 1 (pf 30 7 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4312 : all 30 3 1 (pf 30 6 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4313 : all 30 4 1 (pf 30 5 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4314 : all 30 5 1 (pf 30 4 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4315 : all 30 6 1 (pf 30 3 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s4316 : all 30 7 1 (pf 30 2 1 (pf 31 17 1 (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound32
