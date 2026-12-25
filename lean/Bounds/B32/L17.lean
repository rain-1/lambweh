import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s1622 : all 28 2 2 (pf 28 23 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1623 : all 28 3 2 (pf 28 22 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1624 : all 27 2 3 (pl (pf 28 21 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1626 : all 27 3 3 (pl (pf 28 20 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1628 : all 28 19 2 (pa (.lam (.var 2)) (pl (good 500 cert))) = true := by decide +kernel
theorem s1629 : all 26 2 4 (pl (pl (pf 28 19 2 (pl (good 500 cert))))) = true := by decide +kernel
theorem s1631 : all 27 2 2 (pf 27 2 2 (pf 28 19 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1633 : all 28 7 2 (pf 28 18 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1634 : all 27 6 3 (pl (pf 28 17 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1635 : all 27 2 2 (pf 27 4 2 (pf 28 17 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1636 : all 27 3 2 (pf 27 3 2 (pf 28 17 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1637 : all 27 4 2 (pf 27 2 2 (pf 28 17 2 (pl (good 500 cert)))) = true := by decide +kernel
theorem s1639 : all 28 9 2 (pf 28 16 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1640 : all 28 10 2 (pf 28 15 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1641 : all 28 11 2 (pf 28 14 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1642 : all 28 12 2 (pf 28 13 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1643 : all 28 13 2 (pf 28 12 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s1644 : all 28 14 2 (pf 28 11 2 (pl (good 500 cert))) = true := by decide +kernel
end BLC.Bound32
