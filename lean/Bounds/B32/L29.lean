import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s2604 : all 29 2 2 (pl (pf 30 24 1 (good 500 cert))) = true := by decide +kernel
theorem s2606 : all 29 3 2 (pl (pf 30 23 1 (good 500 cert))) = true := by decide +kernel
theorem s2608 : all 28 2 3 (pl (pl (pf 30 22 1 (good 500 cert)))) = true := by decide +kernel
theorem s2610 : all 29 2 1 (pf 29 2 1 (pf 30 22 1 (good 500 cert))) = true := by decide +kernel
theorem s2612 : all 30 7 1 (pf 30 21 1 (good 500 cert)) = true := by decide +kernel
theorem s2613 : all 30 20 1 (pa (.lam (.lam (.var 2))) (good 500 cert)) = true := by decide +kernel
theorem s2614 : all 27 2 4 (pl (pl (pl (pf 30 20 1 (good 500 cert))))) = true := by decide +kernel
theorem s2616 : all 28 2 2 (pf 28 2 2 (pl (pf 30 20 1 (good 500 cert)))) = true := by decide +kernel
theorem s2618 : all 29 2 1 (pf 29 4 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s2619 : all 29 3 1 (pf 29 3 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s2620 : all 29 4 1 (pf 29 2 1 (pf 30 20 1 (good 500 cert))) = true := by decide +kernel
theorem s2622 : all 29 7 2 (pl (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s2623 : all 29 2 1 (pf 29 5 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s2624 : all 29 3 1 (pf 29 4 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s2625 : all 29 4 1 (pf 29 3 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s2626 : all 29 5 1 (pf 29 2 1 (pf 30 19 1 (good 500 cert))) = true := by decide +kernel
theorem s2628 : all 28 6 3 (pl (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s2629 : all 28 2 2 (pf 28 4 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s2630 : all 28 3 2 (pf 28 3 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s2631 : all 28 4 2 (pf 28 2 2 (pl (pf 30 18 1 (good 500 cert)))) = true := by decide +kernel
theorem s2633 : all 29 2 1 (pf 29 6 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s2634 : all 29 3 1 (pf 29 5 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s2635 : all 29 4 1 (pf 29 4 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s2636 : all 29 5 1 (pf 29 3 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s2637 : all 29 6 1 (pf 29 2 1 (pf 30 18 1 (good 500 cert))) = true := by decide +kernel
theorem s2639 : all 29 9 2 (pl (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2640 : all 29 2 1 (pf 29 7 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2641 : all 29 3 1 (pf 29 6 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2642 : all 29 4 1 (pf 29 5 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2643 : all 29 5 1 (pf 29 4 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2644 : all 29 6 1 (pf 29 3 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
theorem s2645 : all 29 7 1 (pf 29 2 1 (pf 30 17 1 (good 500 cert))) = true := by decide +kernel
end BLC.Bound32
