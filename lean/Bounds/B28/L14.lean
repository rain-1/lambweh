import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s170 : all 24 10 2 (pf 24 12 2 (good 200 cert)) = true := by decide +kernel
theorem s171 : all 24 11 2 (pf 24 11 2 (good 200 cert)) = true := by decide +kernel
theorem s172 : all 24 12 2 (pf 24 10 2 (good 200 cert)) = true := by decide +kernel
theorem s173 : all 24 13 2 (pf 24 9 2 (good 200 cert)) = true := by decide +kernel
theorem s174 : all 24 14 2 (pf 24 8 2 (good 200 cert)) = true := by decide +kernel
theorem s175 : all 24 15 2 (pf 24 7 2 (good 200 cert)) = true := by decide +kernel
theorem s176 : all 24 16 2 (pf 24 6 2 (good 200 cert)) = true := by decide +kernel
theorem s177 : all 24 17 2 (pf 24 5 2 (good 200 cert)) = true := by decide +kernel
theorem s178 : all 24 18 2 (pf 24 4 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
