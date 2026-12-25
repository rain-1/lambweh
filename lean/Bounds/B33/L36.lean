import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s5894 : all 31 2 1 (pf 31 26 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s5895 : all 31 3 1 (pf 31 25 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s5896 : all 30 2 2 (pl (pf 31 24 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5898 : all 30 3 2 (pl (pf 31 23 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5900 : all 29 2 3 (pl (pl (pf 31 22 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5902 : all 30 2 1 (pf 30 2 1 (pf 31 22 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5904 : all 31 7 1 (pf 31 21 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s5905 : all 31 20 1 (pa (.lam (.lam (.var 2))) (pl (good 500 cert))) = true := by decide +kernel
theorem s5906 : all 28 2 4 (pl (pl (pl (pf 31 20 1 (pl (good 500 cert)))))) = true := by decide +kernel
theorem s5908 : all 29 2 2 (pf 29 2 2 (pl (pf 31 20 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5910 : all 30 2 1 (pf 30 4 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5911 : all 30 3 1 (pf 30 3 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5912 : all 30 4 1 (pf 30 2 1 (pf 31 20 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5914 : all 30 7 2 (pl (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5915 : all 30 2 1 (pf 30 5 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5916 : all 30 3 1 (pf 30 4 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5917 : all 30 4 1 (pf 30 3 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5918 : all 30 5 1 (pf 30 2 1 (pf 31 19 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5920 : all 29 6 3 (pl (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5921 : all 29 2 2 (pf 29 4 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5922 : all 29 3 2 (pf 29 3 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5923 : all 29 4 2 (pf 29 2 2 (pl (pf 31 18 1 (pl (good 500 cert))))) = true := by decide +kernel
theorem s5925 : all 30 2 1 (pf 30 6 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5926 : all 30 3 1 (pf 30 5 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5927 : all 30 4 1 (pf 30 4 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
theorem s5928 : all 30 5 1 (pf 30 3 1 (pf 31 18 1 (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound33
