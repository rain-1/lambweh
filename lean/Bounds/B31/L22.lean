import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1150 : all 26 13 4 (pf 26 8 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1151 : all 26 14 4 (pf 26 7 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1152 : all 26 15 4 (pf 26 6 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1153 : all 26 16 4 (pf 26 5 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1154 : all 26 17 4 (pf 26 4 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1155 : all 26 18 4 (pf 26 3 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1156 : all 26 19 4 (pf 26 2 4 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1158 : all 27 2 3 (pf 27 21 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1159 : all 27 3 3 (pf 27 20 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1160 : all 27 19 3 (pa (.var 2) (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1161 : all 26 2 4 (pl (pf 27 19 3 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s1163 : all 27 5 3 (pf 27 18 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1164 : all 27 6 3 (pf 27 17 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1165 : all 27 7 3 (pf 27 16 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1166 : all 27 8 3 (pf 27 15 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1167 : all 27 9 3 (pf 27 14 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1168 : all 27 10 3 (pf 27 13 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound31
