import BLC.Reg
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
noncomputable def t0 : Tree := .node Tree.nil 334362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t0_ok : t0.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1 : Tree := .node t0 5273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1_ok : t1.ok = true := Tree.ok_node (by decide +kernel) t0_ok rfl
noncomputable def t3 : Tree := .node Tree.nil 5347866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t3_ok : t3.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t4 : Tree := .node t3 5349738 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t4_ok : t4.ok = true := Tree.ok_node (by decide +kernel) t3_ok rfl
noncomputable def t2 : Tree := .node t1 5335578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t4
theorem t2_ok : t2.ok = true := Tree.ok_node (by decide +kernel) t1_ok t4_ok
noncomputable def t6 : Tree := .node Tree.nil 5839386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t6_ok : t6.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t7 : Tree := .node t6 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t6_ok rfl
noncomputable def t9 : Tree := .node Tree.nil 12130842 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t9_ok : t9.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t8 : Tree := .node t7 10721818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) t9
theorem t8_ok : t8.ok = true := Tree.ok_node (by decide +kernel) t7_ok t9_ok
noncomputable def t5 : Tree := .node t2 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t8
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) t2_ok t8_ok
noncomputable def t11 : Tree := .node Tree.nil 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t12 : Tree := .node t11 21343770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) t11_ok rfl
noncomputable def t14 : Tree := .node Tree.nil 21469722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [] (.loop 30) Tree.nil
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t15 : Tree := .node t14 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) t14_ok rfl
noncomputable def t13 : Tree := .node t12 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t15
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok t15_ok
noncomputable def t17 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t18 : Tree := .node t17 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) t17_ok rfl
noncomputable def t20 : Tree := .node Tree.nil 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t19 : Tree := .node t18 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t20
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) t18_ok t20_ok
noncomputable def t16 : Tree := .node t13 24713754 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 2)) [] (.loop 30) t19
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) t13_ok t19_ok
noncomputable def t10 : Tree := .node t5 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t16
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) t5_ok t16_ok
noncomputable def t22 : Tree := .node Tree.nil 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t23 : Tree := .node t22 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t22_ok rfl
noncomputable def t25 : Tree := .node Tree.nil 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t26 : Tree := .node t25 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) t25_ok rfl
noncomputable def t24 : Tree := .node t23 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t26
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) t23_ok t26_ok
noncomputable def t28 : Tree := .node Tree.nil 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t29 : Tree := .node t28 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) t28_ok rfl
noncomputable def t31 : Tree := .node Tree.nil 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t30 : Tree := .node t29 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t31
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) t29_ok t31_ok
noncomputable def t27 : Tree := .node t24 42965530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 3)))) [] (.loop 30) t30
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) t24_ok t30_ok
noncomputable def t33 : Tree := .node Tree.nil 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t34 : Tree := .node t33 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t33_ok rfl
noncomputable def t36 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t35 : Tree := .node t34 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t36
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) t34_ok t36_ok
noncomputable def t38 : Tree := .node Tree.nil 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t39 : Tree := .node t38 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) t38_ok rfl
noncomputable def t41 : Tree := .node Tree.nil 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t40 : Tree := .node t39 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t41
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok t41_ok
noncomputable def t37 : Tree := .node t35 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t40
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) t35_ok t40_ok
noncomputable def t32 : Tree := .node t27 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t37
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t27_ok t37_ok
noncomputable def t21 : Tree := .node t10 42688026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 3) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1, 2]) t32
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t10_ok t32_ok
noncomputable def t43 : Tree := .node Tree.nil 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t44 : Tree := .node t43 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok rfl
noncomputable def t46 : Tree := .node Tree.nil 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t47 : Tree := .node t46 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) t46_ok rfl
noncomputable def t45 : Tree := .node t44 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t47
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) t44_ok t47_ok
noncomputable def t49 : Tree := .node Tree.nil 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t50 : Tree := .node t49 85577882 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) t49_ok rfl
noncomputable def t52 : Tree := .node Tree.nil 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t51 : Tree := .node t50 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t52
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) t50_ok t52_ok
noncomputable def t48 : Tree := .node t45 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t51
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) t45_ok t51_ok
noncomputable def t54 : Tree := .node Tree.nil 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t55 : Tree := .node t54 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) t54_ok rfl
noncomputable def t57 : Tree := .node Tree.nil 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t56 : Tree := .node t55 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t57
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) t55_ok t57_ok
noncomputable def t59 : Tree := .node Tree.nil 90774042 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t60 : Tree := .node t59 93353498 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t60_ok : t60.ok = true := Tree.ok_node (by decide +kernel) t59_ok rfl
noncomputable def t62 : Tree := .node Tree.nil 93428250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t62_ok : t62.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t61 : Tree := .node t60 93415962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) t62
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) t60_ok t62_ok
noncomputable def t58 : Tree := .node t56 87628314 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 2))) [] (.loop 30) t61
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) t56_ok t61_ok
noncomputable def t53 : Tree := .node t48 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t58
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) t48_ok t58_ok
noncomputable def t64 : Tree := .node Tree.nil 93430170 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t64_ok : t64.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t65 : Tree := .node t64 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) t64_ok rfl
noncomputable def t67 : Tree := .node Tree.nil 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t68 : Tree := .node t67 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) t67_ok rfl
noncomputable def t66 : Tree := .node t65 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t68
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) t65_ok t68_ok
noncomputable def t70 : Tree := .node Tree.nil 168739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t71 : Tree := .node t70 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) t70_ok rfl
noncomputable def t73 : Tree := .node Tree.nil 170112538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) Tree.nil
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t72 : Tree := .node t71 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) t73
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) t71_ok t73_ok
noncomputable def t69 : Tree := .node t66 168739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t72
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) t66_ok t72_ok
noncomputable def t75 : Tree := .node Tree.nil 170612250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) Tree.nil
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t76 : Tree := .node t75 170613274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) t75_ok rfl
noncomputable def t78 : Tree := .node Tree.nil 170735130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t77 : Tree := .node t76 170710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) t78
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) t76_ok t78_ok
noncomputable def t80 : Tree := .node Tree.nil 170738390 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t81 : Tree := .node t80 170738586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) t80_ok rfl
noncomputable def t83 : Tree := .node Tree.nil 170746218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t82 : Tree := .node t81 170745974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) t83
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) t81_ok t83_ok
noncomputable def t79 : Tree := .node t77 170736154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) t82
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) t77_ok t82_ok
noncomputable def t74 : Tree := .node t69 170367514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 3))))) [] (.loop 30) t79
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) t69_ok t79_ok
noncomputable def t63 : Tree := .node t53 93430122 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t74
theorem t63_ok : t63.ok = true := Tree.ok_node (by decide +kernel) t53_ok t74_ok
noncomputable def t42 : Tree := .node t21 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t63
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t21_ok t63_ok
noncomputable def t85 : Tree := .node Tree.nil 170760730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) Tree.nil
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t86 : Tree := .node t85 170813978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) t85_ok rfl
noncomputable def t88 : Tree := .node Tree.nil 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t89 : Tree := .node t88 171103770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t88_ok rfl
noncomputable def t87 : Tree := .node t86 170826266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) t89
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) t86_ok t89_ok
noncomputable def t91 : Tree := .node Tree.nil 171131802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t92 : Tree := .node t91 171153946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) t91_ok rfl
noncomputable def t94 : Tree := .node Tree.nil 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t93 : Tree := .node t92 171167898 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 2)) (.var 0)))) [] (.loop 30) t94
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) t92_ok t94_ok
noncomputable def t90 : Tree := .node t87 171131606 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t93
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) t87_ok t93_ok
noncomputable def t96 : Tree := .node Tree.nil 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t97 : Tree := .node t96 171191126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) t96_ok rfl
noncomputable def t99 : Tree := .node Tree.nil 171191510 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t98 : Tree := .node t97 171191130 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t99
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) t97_ok t99_ok
noncomputable def t101 : Tree := .node Tree.nil 171191610 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node t101 171191706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) t101_ok rfl
noncomputable def t104 : Tree := .node Tree.nil 171191962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t103 : Tree := .node t102 171191914 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t104
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) t102_ok t104_ok
noncomputable def t100 : Tree := .node t98 171191606 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t103
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) t98_ok t103_ok
noncomputable def t95 : Tree := .node t90 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t100
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) t90_ok t100_ok
noncomputable def t106 : Tree := .node Tree.nil 171193242 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t107 : Tree := .node t106 171194730 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) t106_ok rfl
noncomputable def t109 : Tree := .node Tree.nil 171534874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t110 : Tree := .node t109 171547162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) t109_ok rfl
noncomputable def t108 : Tree := .node t107 171194778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t110
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) t107_ok t110_ok
noncomputable def t112 : Tree := .node Tree.nil 171549034 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) Tree.nil
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t113 : Tree := .node t112 171549082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) t112_ok rfl
noncomputable def t115 : Tree := .node Tree.nil 183048730 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 1))) [] (.loop 30) Tree.nil
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t114 : Tree := .node t113 182000154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.var 0))) [] (.loop 30) t115
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) t113_ok t115_ok
noncomputable def t111 : Tree := .node t108 171548790 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) t114
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) t108_ok t114_ok
noncomputable def t117 : Tree := .node Tree.nil 186882586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t118 : Tree := .node t117 188291610 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.var 0)) [] (.loop 30) Tree.nil
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) t117_ok rfl
noncomputable def t120 : Tree := .node Tree.nil 194079258 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 1)) [] (.loop 30) Tree.nil
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t119 : Tree := .node t118 194016794 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 1)) [] (.loop 30) t120
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) t118_ok t120_ok
noncomputable def t122 : Tree := .node Tree.nil 194093418 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t122_ok : t122.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t123 : Tree := .node t122 194093466 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t123_ok : t123.ok = true := Tree.ok_node (by decide +kernel) t122_ok rfl
noncomputable def t125 : Tree := .node Tree.nil 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t125_ok : t125.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t124 : Tree := .node t123 194583066 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 1)) [] (.loop 30) t125
theorem t124_ok : t124.ok = true := Tree.ok_node (by decide +kernel) t123_ok t125_ok
noncomputable def t121 : Tree := .node t119 194091546 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 1)) [] (.loop 30) t124
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) t119_ok t124_ok
noncomputable def t116 : Tree := .node t111 186832410 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) t121
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) t111_ok t121_ok
noncomputable def t105 : Tree := .node t95 171193046 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t116
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) t95_ok t116_ok
noncomputable def t127 : Tree := .node Tree.nil 337079834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 2) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [1]) Tree.nil
theorem t127_ok : t127.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t128 : Tree := .node t127 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t128_ok : t128.ok = true := Tree.ok_node (by decide +kernel) t127_ok rfl
noncomputable def t130 : Tree := .node Tree.nil 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t130_ok : t130.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t131 : Tree := .node t130 337479086 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t131_ok : t131.ok = true := Tree.ok_node (by decide +kernel) t130_ok rfl
noncomputable def t129 : Tree := .node t128 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t131
theorem t129_ok : t129.ok = true := Tree.ok_node (by decide +kernel) t128_ok t131_ok
noncomputable def t133 : Tree := .node Tree.nil 337540634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 2))))) [] (.loop 30) Tree.nil
theorem t133_ok : t133.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t134 : Tree := .node t133 339286554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 2)))) [] (.loop 30) Tree.nil
theorem t134_ok : t134.ok = true := Tree.ok_node (by decide +kernel) t133_ok rfl
noncomputable def t136 : Tree := .node Tree.nil 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t136_ok : t136.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t135 : Tree := .node t134 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) t136
theorem t135_ok : t135.ok = true := Tree.ok_node (by decide +kernel) t134_ok t136_ok
noncomputable def t132 : Tree := .node t129 337479578 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t135
theorem t132_ok : t132.ok = true := Tree.ok_node (by decide +kernel) t129_ok t135_ok
noncomputable def t138 : Tree := .node Tree.nil 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t138_ok : t138.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t139 : Tree := .node t138 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t139_ok : t139.ok = true := Tree.ok_node (by decide +kernel) t138_ok rfl
noncomputable def t141 : Tree := .node Tree.nil 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t141_ok : t141.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t140 : Tree := .node t139 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t141
theorem t140_ok : t140.ok = true := Tree.ok_node (by decide +kernel) t139_ok t141_ok
noncomputable def t143 : Tree := .node Tree.nil 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t143_ok : t143.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t144 : Tree := .node t143 340225562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [0, 2]) Tree.nil
theorem t144_ok : t144.ok = true := Tree.ok_node (by decide +kernel) t143_ok rfl
noncomputable def t146 : Tree := .node Tree.nil 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t146_ok : t146.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t145 : Tree := .node t144 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) t146
theorem t145_ok : t145.ok = true := Tree.ok_node (by decide +kernel) t144_ok t146_ok
noncomputable def t142 : Tree := .node t140 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t145
theorem t142_ok : t142.ok = true := Tree.ok_node (by decide +kernel) t140_ok t145_ok
noncomputable def t137 : Tree := .node t132 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) t142
theorem t137_ok : t137.ok = true := Tree.ok_node (by decide +kernel) t132_ok t142_ok
noncomputable def t148 : Tree := .node Tree.nil 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t148_ok : t148.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t149 : Tree := .node t148 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t149_ok : t149.ok = true := Tree.ok_node (by decide +kernel) t148_ok rfl
noncomputable def t151 : Tree := .node Tree.nil 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t151_ok : t151.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t152 : Tree := .node t151 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t152_ok : t152.ok = true := Tree.ok_node (by decide +kernel) t151_ok rfl
noncomputable def t150 : Tree := .node t149 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t152
theorem t150_ok : t150.ok = true := Tree.ok_node (by decide +kernel) t149_ok t152_ok
noncomputable def t154 : Tree := .node Tree.nil 341227034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0]) Tree.nil
theorem t154_ok : t154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t155 : Tree := .node t154 341228058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 2) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0, 1]) Tree.nil
theorem t155_ok : t155.ok = true := Tree.ok_node (by decide +kernel) t154_ok rfl
noncomputable def t157 : Tree := .node Tree.nil 341421594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0, 1]) Tree.nil
theorem t157_ok : t157.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t156 : Tree := .node t155 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) t157
theorem t156_ok : t156.ok = true := Tree.ok_node (by decide +kernel) t155_ok t157_ok
noncomputable def t153 : Tree := .node t150 341224986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0, 1]) t156
theorem t153_ok : t153.ok = true := Tree.ok_node (by decide +kernel) t150_ok t156_ok
noncomputable def t159 : Tree := .node Tree.nil 341470746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t159_ok : t159.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t160 : Tree := .node t159 341472794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t160_ok : t160.ok = true := Tree.ok_node (by decide +kernel) t159_ok rfl
noncomputable def t162 : Tree := .node Tree.nil 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t162_ok : t162.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t161 : Tree := .node t160 341473818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 2)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0, 1]) t162
theorem t161_ok : t161.ok = true := Tree.ok_node (by decide +kernel) t160_ok t162_ok
noncomputable def t164 : Tree := .node Tree.nil 341477274 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t164_ok : t164.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t165 : Tree := .node t164 341492438 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [0]) Tree.nil
theorem t165_ok : t165.ok = true := Tree.ok_node (by decide +kernel) t164_ok rfl
noncomputable def t167 : Tree := .node Tree.nil 341500022 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1, 2]) Tree.nil
theorem t167_ok : t167.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t166 : Tree := .node t165 341492634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t167
theorem t166_ok : t166.ok = true := Tree.ok_node (by decide +kernel) t165_ok t167_ok
noncomputable def t163 : Tree := .node t161 341476782 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t166
theorem t163_ok : t163.ok = true := Tree.ok_node (by decide +kernel) t161_ok t166_ok
noncomputable def t158 : Tree := .node t153 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t163
theorem t158_ok : t158.ok = true := Tree.ok_node (by decide +kernel) t153_ok t163_ok
noncomputable def t147 : Tree := .node t137 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t158
theorem t147_ok : t147.ok = true := Tree.ok_node (by decide +kernel) t137_ok t158_ok
noncomputable def t126 : Tree := .node t105 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t147
theorem t126_ok : t126.ok = true := Tree.ok_node (by decide +kernel) t105_ok t147_ok
noncomputable def t84 : Tree := .node t42 170746266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t126
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) t42_ok t126_ok
noncomputable def t169 : Tree := .node Tree.nil 341500314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0, 1]) Tree.nil
theorem t169_ok : t169.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t170 : Tree := .node t169 341547546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 2) (.var 0))))) [] (.loop 30) Tree.nil
theorem t170_ok : t170.ok = true := Tree.ok_node (by decide +kernel) t169_ok rfl
noncomputable def t172 : Tree := .node Tree.nil 341678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t172_ok : t172.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t173 : Tree := .node t172 341731866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 2))))) [] (.loop 30) Tree.nil
theorem t173_ok : t173.ok = true := Tree.ok_node (by decide +kernel) t172_ok rfl
noncomputable def t171 : Tree := .node t170 341628442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.rcyc [1, 0, 0] [0]) t173
theorem t171_ok : t171.ok = true := Tree.ok_node (by decide +kernel) t170_ok t173_ok
noncomputable def t175 : Tree := .node Tree.nil 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t175_ok : t175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t176 : Tree := .node t175 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t176_ok : t176.ok = true := Tree.ok_node (by decide +kernel) t175_ok rfl
noncomputable def t178 : Tree := .node Tree.nil 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t178_ok : t178.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t177 : Tree := .node t176 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t178
theorem t177_ok : t177.ok = true := Tree.ok_node (by decide +kernel) t176_ok t178_ok
noncomputable def t174 : Tree := .node t171 341744154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 2))))) [] (.loop 30) t177
theorem t174_ok : t174.ok = true := Tree.ok_node (by decide +kernel) t171_ok t177_ok
noncomputable def t180 : Tree := .node Tree.nil 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t180_ok : t180.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t181 : Tree := .node t180 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t181_ok : t181.ok = true := Tree.ok_node (by decide +kernel) t180_ok rfl
noncomputable def t183 : Tree := .node Tree.nil 342263706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t183_ok : t183.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t184 : Tree := .node t183 342333978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 2)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t184_ok : t184.ok = true := Tree.ok_node (by decide +kernel) t183_ok rfl
noncomputable def t182 : Tree := .node t181 342263214 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t184
theorem t182_ok : t182.ok = true := Tree.ok_node (by decide +kernel) t181_ok t184_ok
noncomputable def t186 : Tree := .node Tree.nil 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t186_ok : t186.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t187 : Tree := .node t186 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t187_ok : t187.ok = true := Tree.ok_node (by decide +kernel) t186_ok rfl
noncomputable def t189 : Tree := .node Tree.nil 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t189_ok : t189.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t188 : Tree := .node t187 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t189
theorem t188_ok : t188.ok = true := Tree.ok_node (by decide +kernel) t187_ok t189_ok
noncomputable def t185 : Tree := .node t182 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t188
theorem t185_ok : t185.ok = true := Tree.ok_node (by decide +kernel) t182_ok t188_ok
noncomputable def t179 : Tree := .node t174 342208026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0, 1]) t185
theorem t179_ok : t179.ok = true := Tree.ok_node (by decide +kernel) t174_ok t185_ok
noncomputable def t191 : Tree := .node Tree.nil 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t191_ok : t191.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t192 : Tree := .node t191 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t192_ok : t192.ok = true := Tree.ok_node (by decide +kernel) t191_ok rfl
noncomputable def t194 : Tree := .node Tree.nil 342382266 (.app (.lam (.app (.var 0) (.app (.var 2) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t194_ok : t194.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t195 : Tree := .node t194 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t195_ok : t195.ok = true := Tree.ok_node (by decide +kernel) t194_ok rfl
noncomputable def t193 : Tree := .node t192 342382254 (.app (.lam (.app (.var 2) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t195
theorem t193_ok : t193.ok = true := Tree.ok_node (by decide +kernel) t192_ok t195_ok
noncomputable def t197 : Tree := .node Tree.nil 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t197_ok : t197.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t198 : Tree := .node t197 342383214 (.app (.lam (.app (.app (.var 2) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t198_ok : t198.ok = true := Tree.ok_node (by decide +kernel) t197_ok rfl
noncomputable def t200 : Tree := .node Tree.nil 342383514 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 2) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t200_ok : t200.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t199 : Tree := .node t198 342383226 (.app (.lam (.app (.app (.var 0) (.var 2)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t200
theorem t199_ok : t199.ok = true := Tree.ok_node (by decide +kernel) t198_ok t200_ok
noncomputable def t196 : Tree := .node t193 342383022 (.app (.lam (.app (.var 2) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t199
theorem t196_ok : t196.ok = true := Tree.ok_node (by decide +kernel) t193_ok t199_ok
noncomputable def t202 : Tree := .node Tree.nil 342384282 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t202_ok : t202.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t203 : Tree := .node t202 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t203_ok : t203.ok = true := Tree.ok_node (by decide +kernel) t202_ok rfl
noncomputable def t205 : Tree := .node Tree.nil 342386094 (.app (.lam (.app (.app (.var 2) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t205_ok : t205.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t204 : Tree := .node t203 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t205
theorem t204_ok : t204.ok = true := Tree.ok_node (by decide +kernel) t203_ok t205_ok
noncomputable def t207 : Tree := .node Tree.nil 342386586 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 2)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t207_ok : t207.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t208 : Tree := .node t207 342391146 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 2))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t208_ok : t208.ok = true := Tree.ok_node (by decide +kernel) t207_ok rfl
noncomputable def t210 : Tree := .node Tree.nil 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t210_ok : t210.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t209 : Tree := .node t208 342391194 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 2))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t210
theorem t209_ok : t209.ok = true := Tree.ok_node (by decide +kernel) t208_ok t210_ok
noncomputable def t206 : Tree := .node t204 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t209
theorem t206_ok : t206.ok = true := Tree.ok_node (by decide +kernel) t204_ok t209_ok
noncomputable def t201 : Tree := .node t196 342384234 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t206
theorem t201_ok : t201.ok = true := Tree.ok_node (by decide +kernel) t196_ok t206_ok
noncomputable def t190 : Tree := .node t179 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t201
theorem t190_ok : t190.ok = true := Tree.ok_node (by decide +kernel) t179_ok t201_ok
noncomputable def t212 : Tree := .node Tree.nil 343098070 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 1] (.loop 30) Tree.nil
theorem t212_ok : t212.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t213 : Tree := .node t212 343098266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t213_ok : t213.ok = true := Tree.ok_node (by decide +kernel) t212_ok rfl
noncomputable def t215 : Tree := .node Tree.nil 343501338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 2)))) [] (.loop 30) Tree.nil
theorem t215_ok : t215.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t216 : Tree := .node t215 343513626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 2)))) [] (.loop 30) Tree.nil
theorem t216_ok : t216.ok = true := Tree.ok_node (by decide +kernel) t215_ok rfl
noncomputable def t214 : Tree := .node t213 343120410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 1)))) [] (.loop 30) t216
theorem t214_ok : t214.ok = true := Tree.ok_node (by decide +kernel) t213_ok t216_ok
noncomputable def t218 : Tree := .node Tree.nil 343515498 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0, 0] (.spine 2 30) Tree.nil
theorem t218_ok : t218.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t219 : Tree := .node t218 343515546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0] (.spine 1 30) Tree.nil
theorem t219_ok : t219.ok = true := Tree.ok_node (by decide +kernel) t218_ok rfl
noncomputable def t221 : Tree := .node Tree.nil 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t221_ok : t221.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t220 : Tree := .node t219 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t221
theorem t220_ok : t220.ok = true := Tree.ok_node (by decide +kernel) t219_ok t221_ok
noncomputable def t217 : Tree := .node t214 343515254 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0, 0] (.loop 30) t220
theorem t217_ok : t217.ok = true := Tree.ok_node (by decide +kernel) t214_ok t220_ok
noncomputable def t223 : Tree := .node Tree.nil 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t223_ok : t223.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t224 : Tree := .node t223 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t224_ok : t224.ok = true := Tree.ok_node (by decide +kernel) t223_ok rfl
noncomputable def t226 : Tree := .node Tree.nil 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t226_ok : t226.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t225 : Tree := .node t224 345578010 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 0))) [] (.loop 30) t226
theorem t225_ok : t225.ok = true := Tree.ok_node (by decide +kernel) t224_ok t226_ok
noncomputable def t228 : Tree := .node Tree.nil 366549530 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.var 1))) [] (.loop 30) Tree.nil
theorem t228_ok : t228.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t229 : Tree := .node t228 373582362 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t229_ok : t229.ok = true := Tree.ok_node (by decide +kernel) t228_ok rfl
noncomputable def t231 : Tree := .node Tree.nil 373665306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0, 1]) Tree.nil
theorem t231_ok : t231.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t230 : Tree := .node t229 373594650 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.var 0)) [] (.loop 30) t231
theorem t230_ok : t230.ok = true := Tree.ok_node (by decide +kernel) t229_ok t231_ok
noncomputable def t227 : Tree := .node t225 355015194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 0)))) [] (.loop 30) t230
theorem t227_ok : t227.ok = true := Tree.ok_node (by decide +kernel) t225_ok t230_ok
noncomputable def t222 : Tree := .node t217 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) t227
theorem t222_ok : t222.ok = true := Tree.ok_node (by decide +kernel) t217_ok t227_ok
noncomputable def t233 : Tree := .node Tree.nil 373791258 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t233_ok : t233.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t234 : Tree := .node t233 373889562 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.var 0)) [] (.loop 30) Tree.nil
theorem t234_ok : t234.ok = true := Tree.ok_node (by decide +kernel) t233_ok rfl
noncomputable def t236 : Tree := .node Tree.nil 388209178 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t236_ok : t236.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t237 : Tree := .node t236 389618202 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.var 1)) [] (.loop 30) Tree.nil
theorem t237_ok : t237.ok = true := Tree.ok_node (by decide +kernel) t236_ok rfl
noncomputable def t235 : Tree := .node t234 388159002 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 1)) [0, 0, 0] (.rcyc [1, 0] [0]) t237
theorem t235_ok : t235.ok = true := Tree.ok_node (by decide +kernel) t234_ok t237_ok
noncomputable def t239 : Tree := .node Tree.nil 673412634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t239_ok : t239.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t240 : Tree := .node t239 673437210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t240_ok : t240.ok = true := Tree.ok_node (by decide +kernel) t239_ok rfl
noncomputable def t242 : Tree := .node Tree.nil 674448186 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t242_ok : t242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t241 : Tree := .node t240 673609242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [] (.loop 30) t242
theorem t241_ok : t241.ok = true := Tree.ok_node (by decide +kernel) t240_ok t242_ok
noncomputable def t238 : Tree := .node t235 672733722 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) t241
theorem t238_ok : t238.ok = true := Tree.ok_node (by decide +kernel) t235_ok t241_ok
noncomputable def t244 : Tree := .node Tree.nil 674472346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t244_ok : t244.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t245 : Tree := .node t244 674508090 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t245_ok : t245.ok = true := Tree.ok_node (by decide +kernel) t244_ok rfl
noncomputable def t247 : Tree := .node Tree.nil 674865562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t247_ok : t247.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t246 : Tree := .node t245 674508442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t247
theorem t246_ok : t246.ok = true := Tree.ok_node (by decide +kernel) t245_ok t247_ok
noncomputable def t249 : Tree := .node Tree.nil 674957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t249_ok : t249.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t250 : Tree := .node t249 674957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t250_ok : t250.ok = true := Tree.ok_node (by decide +kernel) t249_ok rfl
noncomputable def t252 : Tree := .node Tree.nil 679582234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t252_ok : t252.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t251 : Tree := .node t250 674957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t252
theorem t251_ok : t251.ok = true := Tree.ok_node (by decide +kernel) t250_ok t252_ok
noncomputable def t248 : Tree := .node t246 674869402 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t251
theorem t248_ok : t248.ok = true := Tree.ok_node (by decide +kernel) t246_ok t251_ok
noncomputable def t243 : Tree := .node t238 674455962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) t248
theorem t243_ok : t243.ok = true := Tree.ok_node (by decide +kernel) t238_ok t248_ok
noncomputable def t232 : Tree := .node t222 373720218 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t243
theorem t232_ok : t232.ok = true := Tree.ok_node (by decide +kernel) t222_ok t243_ok
noncomputable def t211 : Tree := .node t190 343070234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.rcyc [0, 0, 1] [0]) t232
theorem t211_ok : t211.ok = true := Tree.ok_node (by decide +kernel) t190_ok t232_ok
noncomputable def t254 : Tree := .node Tree.nil 679729690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t254_ok : t254.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t255 : Tree := .node t254 679975450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 3)))))) [] (.loop 30) Tree.nil
theorem t255_ok : t255.ok = true := Tree.ok_node (by decide +kernel) t254_ok rfl
noncomputable def t257 : Tree := .node Tree.nil 680225306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t257_ok : t257.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t258 : Tree := .node t257 680241690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t258_ok : t258.ok = true := Tree.ok_node (by decide +kernel) t257_ok rfl
noncomputable def t256 : Tree := .node t255 680221210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) t258
theorem t256_ok : t256.ok = true := Tree.ok_node (by decide +kernel) t255_ok t258_ok
noncomputable def t260 : Tree := .node Tree.nil 680323610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t260_ok : t260.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t261 : Tree := .node t260 680346326 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [0, 1] (.loop 30) Tree.nil
theorem t261_ok : t261.ok = true := Tree.ok_node (by decide +kernel) t260_ok rfl
noncomputable def t263 : Tree := .node Tree.nil 680368666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t263_ok : t263.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t262 : Tree := .node t261 680346522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t263
theorem t262_ok : t262.ok = true := Tree.ok_node (by decide +kernel) t261_ok t263_ok
noncomputable def t259 : Tree := .node t256 680319514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t262
theorem t259_ok : t259.ok = true := Tree.ok_node (by decide +kernel) t256_ok t262_ok
noncomputable def t265 : Tree := .node Tree.nil 680370538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t265_ok : t265.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t266 : Tree := .node t265 680370586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t266_ok : t266.ok = true := Tree.ok_node (by decide +kernel) t265_ok rfl
noncomputable def t268 : Tree := .node Tree.nil 680434202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t268_ok : t268.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t267 : Tree := .node t266 680421914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) t268
theorem t267_ok : t267.ok = true := Tree.ok_node (by decide +kernel) t266_ok t268_ok
noncomputable def t270 : Tree := .node Tree.nil 680436074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t270_ok : t270.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t271 : Tree := .node t270 680436122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t271_ok : t271.ok = true := Tree.ok_node (by decide +kernel) t270_ok rfl
noncomputable def t273 : Tree := .node Tree.nil 680739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t273_ok : t273.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t272 : Tree := .node t271 680711706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) t273
theorem t272_ok : t272.ok = true := Tree.ok_node (by decide +kernel) t271_ok t273_ok
noncomputable def t269 : Tree := .node t267 680435830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t272
theorem t269_ok : t269.ok = true := Tree.ok_node (by decide +kernel) t267_ok t272_ok
noncomputable def t264 : Tree := .node t259 680370294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t269
theorem t264_ok : t264.ok = true := Tree.ok_node (by decide +kernel) t259_ok t269_ok
noncomputable def t275 : Tree := .node Tree.nil 680761882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t275_ok : t275.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t276 : Tree := .node t275 681142810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t276_ok : t276.ok = true := Tree.ok_node (by decide +kernel) t275_ok rfl
noncomputable def t278 : Tree := .node Tree.nil 681156726 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t278_ok : t278.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t279 : Tree := .node t278 681156970 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) Tree.nil
theorem t279_ok : t279.ok = true := Tree.ok_node (by decide +kernel) t278_ok rfl
noncomputable def t277 : Tree := .node t276 681155098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t279
theorem t277_ok : t277.ok = true := Tree.ok_node (by decide +kernel) t276_ok t279_ok
noncomputable def t281 : Tree := .node Tree.nil 681793050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [0, 0, 1, 0, 1] (.loop 30) Tree.nil
theorem t281_ok : t281.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t282 : Tree := .node t281 681798170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t282_ok : t282.ok = true := Tree.ok_node (by decide +kernel) t281_ok rfl
noncomputable def t284 : Tree := .node Tree.nil 681891354 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t284_ok : t284.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t283 : Tree := .node t282 681814554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 1 30) t284
theorem t283_ok : t283.ok = true := Tree.ok_node (by decide +kernel) t282_ok t284_ok
noncomputable def t280 : Tree := .node t277 681157018 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t283
theorem t280_ok : t280.ok = true := Tree.ok_node (by decide +kernel) t277_ok t283_ok
noncomputable def t286 : Tree := .node Tree.nil 681994778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t286_ok : t286.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t287 : Tree := .node t286 682007066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t287_ok : t287.ok = true := Tree.ok_node (by decide +kernel) t286_ok rfl
noncomputable def t289 : Tree := .node Tree.nil 682008938 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t289_ok : t289.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t288 : Tree := .node t287 682008694 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t289
theorem t288_ok : t288.ok = true := Tree.ok_node (by decide +kernel) t287_ok t289_ok
noncomputable def t291 : Tree := .node Tree.nil 682207770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 4)] 0) Tree.nil
theorem t291_ok : t291.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t292 : Tree := .node t291 682781210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t292_ok : t292.ok = true := Tree.ok_node (by decide +kernel) t291_ok rfl
noncomputable def t294 : Tree := .node Tree.nil 682924570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t294_ok : t294.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t293 : Tree := .node t292 682923546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t294
theorem t293_ok : t293.ok = true := Tree.ok_node (by decide +kernel) t292_ok t294_ok
noncomputable def t290 : Tree := .node t288 682008986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t293
theorem t290_ok : t290.ok = true := Tree.ok_node (by decide +kernel) t288_ok t293_ok
noncomputable def t285 : Tree := .node t280 681941530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 0)))))) [] (.loop 30) t290
theorem t285_ok : t285.ok = true := Tree.ok_node (by decide +kernel) t280_ok t290_ok
noncomputable def t274 : Tree := .node t264 680739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t285
theorem t274_ok : t274.ok = true := Tree.ok_node (by decide +kernel) t264_ok t285_ok
noncomputable def t296 : Tree := .node Tree.nil 682952922 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t296_ok : t296.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t297 : Tree := .node t296 682952938 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t297_ok : t297.ok = true := Tree.ok_node (by decide +kernel) t296_ok rfl
noncomputable def t299 : Tree := .node Tree.nil 682953322 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t299_ok : t299.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t300 : Tree := .node t299 682953882 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t300_ok : t300.ok = true := Tree.ok_node (by decide +kernel) t299_ok rfl
noncomputable def t298 : Tree := .node t297 682953114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t300
theorem t298_ok : t298.ok = true := Tree.ok_node (by decide +kernel) t297_ok t300_ok
noncomputable def t302 : Tree := .node Tree.nil 684216474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t302_ok : t302.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t303 : Tree := .node t302 684251674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t303_ok : t303.ok = true := Tree.ok_node (by decide +kernel) t302_ok rfl
noncomputable def t305 : Tree := .node Tree.nil 684300826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t305_ok : t305.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t304 : Tree := .node t303 684255770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 1 30) t305
theorem t304_ok : t304.ok = true := Tree.ok_node (by decide +kernel) t303_ok t305_ok
noncomputable def t301 : Tree := .node t298 682984602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t304
theorem t301_ok : t301.ok = true := Tree.ok_node (by decide +kernel) t298_ok t304_ok
noncomputable def t307 : Tree := .node Tree.nil 684302698 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t307_ok : t307.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t308 : Tree := .node t307 684302746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t308_ok : t308.ok = true := Tree.ok_node (by decide +kernel) t307_ok rfl
noncomputable def t310 : Tree := .node Tree.nil 684354074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t310_ok : t310.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t309 : Tree := .node t308 684314778 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0)))) [] (.loop 30) t310
theorem t309_ok : t309.ok = true := Tree.ok_node (by decide +kernel) t308_ok t310_ok
noncomputable def t312 : Tree := .node Tree.nil 684497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t312_ok : t312.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t313 : Tree := .node t312 684511386 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t313_ok : t313.ok = true := Tree.ok_node (by decide +kernel) t312_ok rfl
noncomputable def t315 : Tree := .node Tree.nil 684525786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t315_ok : t315.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t314 : Tree := .node t313 684524150 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t315
theorem t314_ok : t314.ok = true := Tree.ok_node (by decide +kernel) t313_ok t315_ok
noncomputable def t311 : Tree := .node t309 684413082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t314
theorem t311_ok : t311.ok = true := Tree.ok_node (by decide +kernel) t309_ok t314_ok
noncomputable def t306 : Tree := .node t301 684302454 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t311
theorem t306_ok : t306.ok = true := Tree.ok_node (by decide +kernel) t301_ok t311_ok
noncomputable def t317 : Tree := .node Tree.nil 684525978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t317_ok : t317.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t318 : Tree := .node t317 684526186 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t318_ok : t318.ok = true := Tree.ok_node (by decide +kernel) t317_ok rfl
noncomputable def t320 : Tree := .node Tree.nil 684753306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t320_ok : t320.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t321 : Tree := .node t320 684756378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t321_ok : t321.ok = true := Tree.ok_node (by decide +kernel) t320_ok rfl
noncomputable def t319 : Tree := .node t318 684526746 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t321
theorem t319_ok : t319.ok = true := Tree.ok_node (by decide +kernel) t318_ok t321_ok
noncomputable def t323 : Tree := .node Tree.nil 684759402 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t323_ok : t323.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t324 : Tree := .node t323 684759450 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t324_ok : t324.ok = true := Tree.ok_node (by decide +kernel) t323_ok rfl
noncomputable def t326 : Tree := .node Tree.nil 684762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t326_ok : t326.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t325 : Tree := .node t324 684761962 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t326
theorem t325_ok : t325.ok = true := Tree.ok_node (by decide +kernel) t324_ok t326_ok
noncomputable def t322 : Tree := .node t319 684756634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t325
theorem t322_ok : t322.ok = true := Tree.ok_node (by decide +kernel) t319_ok t325_ok
noncomputable def t328 : Tree := .node Tree.nil 684762778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t328_ok : t328.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t329 : Tree := .node t328 684763562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t329_ok : t329.ok = true := Tree.ok_node (by decide +kernel) t328_ok rfl
noncomputable def t331 : Tree := .node Tree.nil 684766362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t331_ok : t331.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t330 : Tree := .node t329 684765802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t331
theorem t330_ok : t330.ok = true := Tree.ok_node (by decide +kernel) t329_ok t331_ok
noncomputable def t333 : Tree := .node Tree.nil 684771562 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t333_ok : t333.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t334 : Tree := .node t333 684771738 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t334_ok : t334.ok = true := Tree.ok_node (by decide +kernel) t333_ok rfl
noncomputable def t336 : Tree := .node Tree.nil 684772506 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t336_ok : t336.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t335 : Tree := .node t334 684771946 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t336
theorem t335_ok : t335.ok = true := Tree.ok_node (by decide +kernel) t334_ok t336_ok
noncomputable def t332 : Tree := .node t330 684771546 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t335
theorem t332_ok : t332.ok = true := Tree.ok_node (by decide +kernel) t330_ok t335_ok
noncomputable def t327 : Tree := .node t322 684762730 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t332
theorem t327_ok : t327.ok = true := Tree.ok_node (by decide +kernel) t322_ok t332_ok
noncomputable def t316 : Tree := .node t306 684525802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) t327
theorem t316_ok : t316.ok = true := Tree.ok_node (by decide +kernel) t306_ok t327_ok
noncomputable def t295 : Tree := .node t274 682938522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t316
theorem t295_ok : t295.ok = true := Tree.ok_node (by decide +kernel) t274_ok t316_ok
noncomputable def t253 : Tree := .node t211 679721498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) t295
theorem t253_ok : t253.ok = true := Tree.ok_node (by decide +kernel) t211_ok t295_ok
noncomputable def t168 : Tree := .node t84 341500266 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0, 1]) t253
theorem t168_ok : t168.ok = true := Tree.ok_node (by decide +kernel) t84_ok t253_ok
noncomputable def t338 : Tree := .node Tree.nil 686058010 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t338_ok : t338.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t339 : Tree := .node t338 686070298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t339_ok : t339.ok = true := Tree.ok_node (by decide +kernel) t338_ok rfl
noncomputable def t341 : Tree := .node Tree.nil 686365210 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 1)))) [] (.loop 30) Tree.nil
theorem t341_ok : t341.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t342 : Tree := .node t341 690148890 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t342_ok : t342.ok = true := Tree.ok_node (by decide +kernel) t341_ok rfl
noncomputable def t340 : Tree := .node t339 686195866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t342
theorem t340_ok : t340.ok = true := Tree.ok_node (by decide +kernel) t339_ok t342_ok
noncomputable def t344 : Tree := .node Tree.nil 697333274 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t344_ok : t344.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t345 : Tree := .node t344 697395738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t345_ok : t345.ok = true := Tree.ok_node (by decide +kernel) t344_ok rfl
noncomputable def t347 : Tree := .node Tree.nil 697409898 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t347_ok : t347.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t346 : Tree := .node t345 697408026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 1))) [] (.spine 1 30) t347
theorem t346_ok : t346.ok = true := Tree.ok_node (by decide +kernel) t345_ok t347_ok
noncomputable def t343 : Tree := .node t340 690199066 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.var 0))) [] (.spine 1 30) t346
theorem t343_ok : t343.ok = true := Tree.ok_node (by decide +kernel) t340_ok t346_ok
noncomputable def t349 : Tree := .node Tree.nil 697899546 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t349_ok : t349.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t350 : Tree := .node t349 711531034 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t350_ok : t350.ok = true := Tree.ok_node (by decide +kernel) t349_ok rfl
noncomputable def t352 : Tree := .node Tree.nil 747170330 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t352_ok : t352.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t353 : Tree := .node t352 747215386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t353_ok : t353.ok = true := Tree.ok_node (by decide +kernel) t352_ok rfl
noncomputable def t351 : Tree := .node t350 747166234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t353
theorem t351_ok : t351.ok = true := Tree.ok_node (by decide +kernel) t350_ok t353_ok
noncomputable def t355 : Tree := .node Tree.nil 747411994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t355_ok : t355.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t356 : Tree := .node t355 747425946 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t356_ok : t356.ok = true := Tree.ok_node (by decide +kernel) t355_ok rfl
noncomputable def t358 : Tree := .node Tree.nil 747440746 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t358_ok : t358.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t357 : Tree := .node t356 747440538 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t358
theorem t357_ok : t357.ok = true := Tree.ok_node (by decide +kernel) t356_ok t358_ok
noncomputable def t354 : Tree := .node t351 747268634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t357
theorem t354_ok : t354.ok = true := Tree.ok_node (by decide +kernel) t351_ok t357_ok
noncomputable def t348 : Tree := .node t343 697409946 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) t354
theorem t348_ok : t348.ok = true := Tree.ok_node (by decide +kernel) t343_ok t354_ok
noncomputable def t360 : Tree := .node Tree.nil 748231194 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) (.var 0)) [] (.loop 30) Tree.nil
theorem t360_ok : t360.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t361 : Tree := .node t360 1342692890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.lam (.app (.var 3) (.var 3))))))) [] (.loop 30) Tree.nil
theorem t361_ok : t361.ok = true := Tree.ok_node (by decide +kernel) t360_ok rfl
noncomputable def t363 : Tree := .node Tree.nil 1343335962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t363_ok : t363.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t364 : Tree := .node t363 1343732250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 0) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t364_ok : t364.ok = true := Tree.ok_node (by decide +kernel) t363_ok rfl
noncomputable def t362 : Tree := .node t361 1342773786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 0)))))) [] (.loop 30) t364
theorem t362_ok : t362.ok = true := Tree.ok_node (by decide +kernel) t361_ok t364_ok
noncomputable def t366 : Tree := .node Tree.nil 1344200822 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t366_ok : t366.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t367 : Tree := .node t366 1344201066 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t367_ok : t367.ok = true := Tree.ok_node (by decide +kernel) t366_ok rfl
noncomputable def t369 : Tree := .node Tree.nil 1345919514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t369_ok : t369.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t368 : Tree := .node t367 1344201114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t369
theorem t368_ok : t368.ok = true := Tree.ok_node (by decide +kernel) t367_ok t369_ok
noncomputable def t365 : Tree := .node t362 1343876634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 0)))))) [] (.loop 30) t368
theorem t365_ok : t365.ok = true := Tree.ok_node (by decide +kernel) t362_ok t368_ok
noncomputable def t371 : Tree := .node Tree.nil 1346877978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 1, 0] []) Tree.nil
theorem t371_ok : t371.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t372 : Tree := .node t371 1347319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t372_ok : t372.ok = true := Tree.ok_node (by decide +kernel) t371_ok rfl
noncomputable def t374 : Tree := .node Tree.nil 1348065818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t374_ok : t374.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t373 : Tree := .node t372 1347906074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 1, 1] []) t374
theorem t373_ok : t373.ok = true := Tree.ok_node (by decide +kernel) t372_ok t374_ok
noncomputable def t376 : Tree := .node Tree.nil 1348311578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t376_ok : t376.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t377 : Tree := .node t376 1348313206 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t377_ok : t377.ok = true := Tree.ok_node (by decide +kernel) t376_ok rfl
noncomputable def t379 : Tree := .node Tree.nil 1348313498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t379_ok : t379.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t378 : Tree := .node t377 1348313450 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1] (.loop 30) t379
theorem t378_ok : t378.ok = true := Tree.ok_node (by decide +kernel) t377_ok t379_ok
noncomputable def t375 : Tree := .node t373 1348105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0)))))) [] (.loop 30) t378
theorem t375_ok : t375.ok = true := Tree.ok_node (by decide +kernel) t373_ok t378_ok
noncomputable def t370 : Tree := .node t365 1346532890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 0))))))) [] (.loop 30) t375
theorem t370_ok : t370.ok = true := Tree.ok_node (by decide +kernel) t365_ok t375_ok
noncomputable def t359 : Tree := .node t348 747441306 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t370
theorem t359_ok : t359.ok = true := Tree.ok_node (by decide +kernel) t348_ok t370_ok
noncomputable def t381 : Tree := .node Tree.nil 1348852250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t381_ok : t381.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t382 : Tree := .node t381 1348892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t382_ok : t382.ok = true := Tree.ok_node (by decide +kernel) t381_ok rfl
noncomputable def t384 : Tree := .node Tree.nil 1348944698 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t384_ok : t384.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t385 : Tree := .node t384 1348952182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t385_ok : t385.ok = true := Tree.ok_node (by decide +kernel) t384_ok rfl
noncomputable def t383 : Tree := .node t382 1348896330 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t385
theorem t383_ok : t383.ok = true := Tree.ok_node (by decide +kernel) t382_ok t385_ok
noncomputable def t387 : Tree := .node Tree.nil 1348952474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t387_ok : t387.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t388 : Tree := .node t387 1348968858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 2)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t388_ok : t388.ok = true := Tree.ok_node (by decide +kernel) t387_ok rfl
noncomputable def t390 : Tree := .node Tree.nil 1349014170 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t390_ok : t390.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t389 : Tree := .node t388 1349011098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t390
theorem t389_ok : t389.ok = true := Tree.ok_node (by decide +kernel) t388_ok t390_ok
noncomputable def t386 : Tree := .node t383 1348952426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t389
theorem t386_ok : t386.ok = true := Tree.ok_node (by decide +kernel) t383_ok t389_ok
noncomputable def t392 : Tree := .node Tree.nil 1349016890 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t392_ok : t392.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t393 : Tree := .node t392 1349065242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t393_ok : t393.ok = true := Tree.ok_node (by decide +kernel) t392_ok rfl
noncomputable def t395 : Tree := .node Tree.nil 1349703194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) Tree.nil
theorem t395_ok : t395.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t394 : Tree := .node t393 1349678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1))))) [] (.loop 30) t395
theorem t394_ok : t394.ok = true := Tree.ok_node (by decide +kernel) t393_ok t395_ok
noncomputable def t397 : Tree := .node Tree.nil 1349755290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t397_ok : t397.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t398 : Tree := .node t397 1349759130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t398_ok : t398.ok = true := Tree.ok_node (by decide +kernel) t397_ok rfl
noncomputable def t400 : Tree := .node Tree.nil 1349912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t400_ok : t400.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t399 : Tree := .node t398 1349911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t400
theorem t399_ok : t399.ok = true := Tree.ok_node (by decide +kernel) t398_ok t400_ok
noncomputable def t396 : Tree := .node t394 1349738906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t399
theorem t396_ok : t396.ok = true := Tree.ok_node (by decide +kernel) t394_ok t399_ok
noncomputable def t391 : Tree := .node t386 1349016138 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t396
theorem t391_ok : t391.ok = true := Tree.ok_node (by decide +kernel) t386_ok t396_ok
noncomputable def t402 : Tree := .node Tree.nil 1349914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t402_ok : t402.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t403 : Tree := .node t402 1349915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t403_ok : t403.ok = true := Tree.ok_node (by decide +kernel) t402_ok rfl
noncomputable def t405 : Tree := .node Tree.nil 1349916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t405_ok : t405.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t406 : Tree := .node t405 1349916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t406_ok : t406.ok = true := Tree.ok_node (by decide +kernel) t405_ok rfl
noncomputable def t404 : Tree := .node t403 1349915546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t406
theorem t404_ok : t404.ok = true := Tree.ok_node (by decide +kernel) t403_ok t406_ok
noncomputable def t408 : Tree := .node Tree.nil 1349917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t408_ok : t408.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t409 : Tree := .node t408 1349917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t409_ok : t409.ok = true := Tree.ok_node (by decide +kernel) t408_ok rfl
noncomputable def t411 : Tree := .node Tree.nil 1351707162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t411_ok : t411.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t410 : Tree := .node t409 1351644698 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 0)))) [] (.loop 30) t411
theorem t410_ok : t410.ok = true := Tree.ok_node (by decide +kernel) t409_ok t411_ok
noncomputable def t407 : Tree := .node t404 1349916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t410
theorem t407_ok : t407.ok = true := Tree.ok_node (by decide +kernel) t404_ok t410_ok
noncomputable def t413 : Tree := .node Tree.nil 1351721322 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t413_ok : t413.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t414 : Tree := .node t413 1351721370 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t414_ok : t414.ok = true := Tree.ok_node (by decide +kernel) t413_ok rfl
noncomputable def t416 : Tree := .node Tree.nil 1358993946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t416_ok : t416.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t415 : Tree := .node t414 1352210970 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.lam (.var 0)))) [] (.loop 30) t416
theorem t415_ok : t415.ok = true := Tree.ok_node (by decide +kernel) t414_ok t416_ok
noncomputable def t418 : Tree := .node Tree.nil 1359387162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t418_ok : t418.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t419 : Tree := .node t418 1359460890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t419_ok : t419.ok = true := Tree.ok_node (by decide +kernel) t418_ok rfl
noncomputable def t421 : Tree := .node Tree.nil 1359583770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t421_ok : t421.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t420 : Tree := .node t419 1359571482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) t421
theorem t420_ok : t420.ok = true := Tree.ok_node (by decide +kernel) t419_ok t421_ok
noncomputable def t417 : Tree := .node t415 1359190554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2))))))) [] (.loop 30) t420
theorem t417_ok : t417.ok = true := Tree.ok_node (by decide +kernel) t415_ok t420_ok
noncomputable def t412 : Tree := .node t407 1351719450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t417
theorem t412_ok : t412.ok = true := Tree.ok_node (by decide +kernel) t407_ok t417_ok
noncomputable def t401 : Tree := .node t391 1349912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t412
theorem t401_ok : t401.ok = true := Tree.ok_node (by decide +kernel) t391_ok t412_ok
noncomputable def t380 : Tree := .node t359 1348772250 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t401
theorem t380_ok : t380.ok = true := Tree.ok_node (by decide +kernel) t359_ok t401_ok
noncomputable def t423 : Tree := .node Tree.nil 1359585642 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t423_ok : t423.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t424 : Tree := .node t423 1359585690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t424_ok : t424.ok = true := Tree.ok_node (by decide +kernel) t423_ok rfl
noncomputable def t426 : Tree := .node Tree.nil 1360161306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t426_ok : t426.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t427 : Tree := .node t426 1360173594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t427_ok : t427.ok = true := Tree.ok_node (by decide +kernel) t426_ok rfl
noncomputable def t425 : Tree := .node t424 1360112154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t427
theorem t425_ok : t425.ok = true := Tree.ok_node (by decide +kernel) t424_ok t427_ok
noncomputable def t429 : Tree := .node Tree.nil 1360452122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t429_ok : t429.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t430 : Tree := .node t429 1360484890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t430_ok : t430.ok = true := Tree.ok_node (by decide +kernel) t429_ok rfl
noncomputable def t432 : Tree := .node Tree.nil 1360648730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t432_ok : t432.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t431 : Tree := .node t430 1360488986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1))))))) [] (.loop 30) t432
theorem t431_ok : t431.ok = true := Tree.ok_node (by decide +kernel) t430_ok t432_ok
noncomputable def t428 : Tree := .node t425 1360443930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))))) [0, 0, 0] (.rcyc [0, 1] [0]) t431
theorem t428_ok : t428.ok = true := Tree.ok_node (by decide +kernel) t425_ok t431_ok
noncomputable def t434 : Tree := .node Tree.nil 1360677402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t434_ok : t434.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t435 : Tree := .node t434 1360692378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t435_ok : t435.ok = true := Tree.ok_node (by decide +kernel) t434_ok rfl
noncomputable def t437 : Tree := .node Tree.nil 1360692810 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t437_ok : t437.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t436 : Tree := .node t435 1360692522 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t437
theorem t436_ok : t436.ok = true := Tree.ok_node (by decide +kernel) t435_ok t437_ok
noncomputable def t439 : Tree := .node Tree.nil 1360741274 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t439_ok : t439.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t440 : Tree := .node t439 1360763418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 2) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t440_ok : t440.ok = true := Tree.ok_node (by decide +kernel) t439_ok rfl
noncomputable def t442 : Tree := .node Tree.nil 1360849434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t442_ok : t442.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t441 : Tree := .node t440 1360845338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.ref 0))))] 0) t442
theorem t441_ok : t441.ok = true := Tree.ok_node (by decide +kernel) t440_ok t442_ok
noncomputable def t438 : Tree := .node t436 1360741078 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0, 1] (.sloop 1 16) t441
theorem t438_ok : t438.ok = true := Tree.ok_node (by decide +kernel) t436_ok t441_ok
noncomputable def t433 : Tree := .node t428 1360665114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t438
theorem t433_ok : t433.ok = true := Tree.ok_node (by decide +kernel) t428_ok t438_ok
noncomputable def t444 : Tree := .node Tree.nil 1360872346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t444_ok : t444.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t445 : Tree := .node t444 1360894490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t445_ok : t445.ok = true := Tree.ok_node (by decide +kernel) t444_ok rfl
noncomputable def t447 : Tree := .node Tree.nil 1360896362 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t447_ok : t447.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t448 : Tree := .node t447 1360896410 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t448_ok : t448.ok = true := Tree.ok_node (by decide +kernel) t447_ok rfl
noncomputable def t446 : Tree := .node t445 1360896118 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t448
theorem t446_ok : t446.ok = true := Tree.ok_node (by decide +kernel) t445_ok t448_ok
noncomputable def t450 : Tree := .node Tree.nil 1360960026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t450_ok : t450.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t451 : Tree := .node t450 1361340954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t451_ok : t451.ok = true := Tree.ok_node (by decide +kernel) t450_ok rfl
noncomputable def t453 : Tree := .node Tree.nil 1361478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t453_ok : t453.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t452 : Tree := .node t451 1361353242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0))))) [] (.loop 30) t453
theorem t452_ok : t452.ok = true := Tree.ok_node (by decide +kernel) t451_ok t453_ok
noncomputable def t449 : Tree := .node t446 1360947738 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))))) [] (.loop 30) t452
theorem t449_ok : t449.ok = true := Tree.ok_node (by decide +kernel) t446_ok t452_ok
noncomputable def t455 : Tree := .node Tree.nil 1362286106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t455_ok : t455.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t456 : Tree := .node t455 1362313942 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t456_ok : t456.ok = true := Tree.ok_node (by decide +kernel) t455_ok rfl
noncomputable def t458 : Tree := .node Tree.nil 1362336282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t458_ok : t458.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t457 : Tree := .node t456 1362314138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t458
theorem t457_ok : t457.ok = true := Tree.ok_node (by decide +kernel) t456_ok t458_ok
noncomputable def t460 : Tree := .node Tree.nil 1362729498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t460_ok : t460.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t461 : Tree := .node t460 1362731126 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0, 0] (.loop 30) Tree.nil
theorem t461_ok : t461.ok = true := Tree.ok_node (by decide +kernel) t460_ok rfl
noncomputable def t463 : Tree := .node Tree.nil 1362731418 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0] (.spine 1 30) Tree.nil
theorem t463_ok : t463.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t462 : Tree := .node t461 1362731370 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0, 0] (.spine 2 30) t463
theorem t462_ok : t462.ok = true := Tree.ok_node (by decide +kernel) t461_ok t463_ok
noncomputable def t459 : Tree := .node t457 1362717210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 2))))) [] (.loop 30) t462
theorem t459_ok : t459.ok = true := Tree.ok_node (by decide +kernel) t457_ok t462_ok
noncomputable def t454 : Tree := .node t449 1361648154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 0))))) [] (.loop 30) t459
theorem t454_ok : t454.ok = true := Tree.ok_node (by decide +kernel) t449_ok t459_ok
noncomputable def t443 : Tree := .node t433 1360872150 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [0, 1] (.loop 30) t454
theorem t443_ok : t443.ok = true := Tree.ok_node (by decide +kernel) t433_ok t454_ok
noncomputable def t465 : Tree := .node Tree.nil 1363307034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t465_ok : t465.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t466 : Tree := .node t465 1363319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t466_ok : t466.ok = true := Tree.ok_node (by decide +kernel) t465_ok rfl
noncomputable def t468 : Tree := .node Tree.nil 1363629594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 1] (.rcyc [0, 1, 0, 0] [0]) Tree.nil
theorem t468_ok : t468.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t469 : Tree := .node t468 1363634714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t469_ok : t469.ok = true := Tree.ok_node (by decide +kernel) t468_ok rfl
noncomputable def t467 : Tree := .node t466 1363596826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [0] .open1 t469
theorem t467_ok : t467.ok = true := Tree.ok_node (by decide +kernel) t466_ok t469_ok
noncomputable def t471 : Tree := .node Tree.nil 1364015642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.lam (.var 1)))))) [0] .open2 Tree.nil
theorem t471_ok : t471.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t472 : Tree := .node t471 1364017878 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0, 1] (.sloop 1 16) Tree.nil
theorem t472_ok : t472.ok = true := Tree.ok_node (by decide +kernel) t471_ok rfl
noncomputable def t474 : Tree := .node Tree.nil 1364040218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t474_ok : t474.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t473 : Tree := .node t472 1364018074 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t474
theorem t473_ok : t473.ok = true := Tree.ok_node (by decide +kernel) t472_ok t474_ok
noncomputable def t470 : Tree := .node t467 1363990042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0, 0] (.rcyc [1, 0, 0] [0]) t473
theorem t470_ok : t470.ok = true := Tree.ok_node (by decide +kernel) t467_ok t473_ok
noncomputable def t476 : Tree := .node Tree.nil 1364105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t476_ok : t476.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t477 : Tree := .node t476 1364634138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t477_ok : t477.ok = true := Tree.ok_node (by decide +kernel) t476_ok rfl
noncomputable def t479 : Tree := .node Tree.nil 1364879898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t479_ok : t479.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t478 : Tree := .node t477 1364830746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t479
theorem t478_ok : t478.ok = true := Tree.ok_node (by decide +kernel) t477_ok t479_ok
noncomputable def t481 : Tree := .node Tree.nil 1364893814 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t481_ok : t481.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t482 : Tree := .node t481 1364894058 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t482_ok : t482.ok = true := Tree.ok_node (by decide +kernel) t481_ok rfl
noncomputable def t484 : Tree := .node Tree.nil 1365518874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t484_ok : t484.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t483 : Tree := .node t482 1364894106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t484
theorem t483_ok : t483.ok = true := Tree.ok_node (by decide +kernel) t482_ok t484_ok
noncomputable def t480 : Tree := .node t478 1364892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t483
theorem t480_ok : t480.ok = true := Tree.ok_node (by decide +kernel) t478_ok t483_ok
noncomputable def t475 : Tree := .node t470 1364093466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))))) [] (.loop 30) t480
theorem t475_ok : t475.ok = true := Tree.ok_node (by decide +kernel) t470_ok t480_ok
noncomputable def t486 : Tree := .node Tree.nil 1365617178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t486_ok : t486.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t487 : Tree := .node t486 1365666330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t487_ok : t487.ok = true := Tree.ok_node (by decide +kernel) t486_ok rfl
noncomputable def t489 : Tree := .node Tree.nil 1365680246 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t489_ok : t489.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t490 : Tree := .node t489 1365680490 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t490_ok : t490.ok = true := Tree.ok_node (by decide +kernel) t489_ok rfl
noncomputable def t488 : Tree := .node t487 1365678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t490
theorem t488_ok : t488.ok = true := Tree.ok_node (by decide +kernel) t487_ok t490_ok
noncomputable def t492 : Tree := .node Tree.nil 1365684378 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t492_ok : t492.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t493 : Tree := .node t492 1365838362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t493_ok : t493.ok = true := Tree.ok_node (by decide +kernel) t492_ok rfl
noncomputable def t495 : Tree := .node Tree.nil 1365850650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t495_ok : t495.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t494 : Tree := .node t493 1365849626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t495
theorem t494_ok : t494.ok = true := Tree.ok_node (by decide +kernel) t493_ok t495_ok
noncomputable def t491 : Tree := .node t488 1365680538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t494
theorem t491_ok : t491.ok = true := Tree.ok_node (by decide +kernel) t488_ok t494_ok
noncomputable def t497 : Tree := .node Tree.nil 1365875226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t497_ok : t497.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t498 : Tree := .node t497 1365876854 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t498_ok : t498.ok = true := Tree.ok_node (by decide +kernel) t497_ok rfl
noncomputable def t500 : Tree := .node Tree.nil 1365877146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t500_ok : t500.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t499 : Tree := .node t498 1365877098 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t500
theorem t499_ok : t499.ok = true := Tree.ok_node (by decide +kernel) t498_ok t500_ok
noncomputable def t502 : Tree := .node Tree.nil 1365901806 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.loop 30) Tree.nil
theorem t502_ok : t502.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t503 : Tree := .node t502 1365902810 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t503_ok : t503.ok = true := Tree.ok_node (by decide +kernel) t502_ok rfl
noncomputable def t505 : Tree := .node Tree.nil 1365905562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t505_ok : t505.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t504 : Tree := .node t503 1365902966 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t505
theorem t504_ok : t504.ok = true := Tree.ok_node (by decide +kernel) t503_ok t505_ok
noncomputable def t501 : Tree := .node t499 1365889178 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [0, 0, 0, 1, 0] [0]) t504
theorem t501_ok : t501.ok = true := Tree.ok_node (by decide +kernel) t499_ok t504_ok
noncomputable def t496 : Tree := .node t491 1365862938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t501
theorem t496_ok : t496.ok = true := Tree.ok_node (by decide +kernel) t491_ok t501_ok
noncomputable def t485 : Tree := .node t475 1365562906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0, 0] [0]) t496
theorem t485_ok : t485.ok = true := Tree.ok_node (by decide +kernel) t475_ok t496_ok
noncomputable def t464 : Tree := .node t443 1363257882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t485
theorem t464_ok : t464.ok = true := Tree.ok_node (by decide +kernel) t443_ok t485_ok
noncomputable def t422 : Tree := .node t380 1359585398 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.loop 30) t464
theorem t422_ok : t422.ok = true := Tree.ok_node (by decide +kernel) t380_ok t464_ok
noncomputable def t507 : Tree := .node Tree.nil 1365906330 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t507_ok : t507.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t508 : Tree := .node t507 1365906858 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t508_ok : t508.ok = true := Tree.ok_node (by decide +kernel) t507_ok rfl
noncomputable def t510 : Tree := .node Tree.nil 1365907098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t510_ok : t510.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t511 : Tree := .node t510 1365907818 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t511_ok : t511.ok = true := Tree.ok_node (by decide +kernel) t510_ok rfl
noncomputable def t509 : Tree := .node t508 1365907050 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) t511
theorem t509_ok : t509.ok = true := Tree.ok_node (by decide +kernel) t508_ok t511_ok
noncomputable def t513 : Tree := .node Tree.nil 1365969114 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t513_ok : t513.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t514 : Tree := .node t513 1365969130 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [0, 1] [0]) Tree.nil
theorem t514_ok : t514.ok = true := Tree.ok_node (by decide +kernel) t513_ok rfl
noncomputable def t516 : Tree := .node Tree.nil 1366596122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 1))))) [] (.sloop 1 16) Tree.nil
theorem t516_ok : t516.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t515 : Tree := .node t514 1365969306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t516
theorem t515_ok : t515.ok = true := Tree.ok_node (by decide +kernel) t514_ok t516_ok
noncomputable def t512 : Tree := .node t509 1365907866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t515
theorem t512_ok : t512.ok = true := Tree.ok_node (by decide +kernel) t509_ok t515_ok
noncomputable def t518 : Tree := .node Tree.nil 1368418842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t518_ok : t518.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t519 : Tree := .node t518 1368431130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t519_ok : t519.ok = true := Tree.ok_node (by decide +kernel) t518_ok rfl
noncomputable def t521 : Tree := .node Tree.nil 1368513050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t521_ok : t521.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t520 : Tree := .node t519 1368445082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t521
theorem t520_ok : t520.ok = true := Tree.ok_node (by decide +kernel) t519_ok t521_ok
noncomputable def t523 : Tree := .node Tree.nil 1368605594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t523_ok : t523.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t524 : Tree := .node t523 1368627738 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 2))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t524_ok : t524.ok = true := Tree.ok_node (by decide +kernel) t523_ok rfl
noncomputable def t526 : Tree := .node Tree.nil 1368812058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t526_ok : t526.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t525 : Tree := .node t524 1368762906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t526
theorem t525_ok : t525.ok = true := Tree.ok_node (by decide +kernel) t524_ok t526_ok
noncomputable def t522 : Tree := .node t520 1368605398 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [0, 1] (.loop 30) t525
theorem t522_ok : t522.ok = true := Tree.ok_node (by decide +kernel) t520_ok t525_ok
noncomputable def t517 : Tree := .node t512 1366610074 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) t522
theorem t517_ok : t517.ok = true := Tree.ok_node (by decide +kernel) t512_ok t522_ok
noncomputable def t528 : Tree := .node Tree.nil 1368825974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t528_ok : t528.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t529 : Tree := .node t528 1368826218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t529_ok : t529.ok = true := Tree.ok_node (by decide +kernel) t528_ok rfl
noncomputable def t531 : Tree := .node Tree.nil 1368838298 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t531_ok : t531.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t532 : Tree := .node t531 1368871066 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t532_ok : t532.ok = true := Tree.ok_node (by decide +kernel) t531_ok rfl
noncomputable def t530 : Tree := .node t529 1368826266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) t532
theorem t530_ok : t530.ok = true := Tree.ok_node (by decide +kernel) t529_ok t532_ok
noncomputable def t534 : Tree := .node Tree.nil 1369008666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t534_ok : t534.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t535 : Tree := .node t534 1369020954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t535_ok : t535.ok = true := Tree.ok_node (by decide +kernel) t534_ok rfl
noncomputable def t537 : Tree := .node Tree.nil 1369022826 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t537_ok : t537.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t536 : Tree := .node t535 1369022582 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t537
theorem t536_ok : t536.ok = true := Tree.ok_node (by decide +kernel) t535_ok t537_ok
noncomputable def t533 : Tree := .node t530 1368984090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) t536
theorem t533_ok : t533.ok = true := Tree.ok_node (by decide +kernel) t530_ok t536_ok
noncomputable def t539 : Tree := .node Tree.nil 1369034906 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t539_ok : t539.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t540 : Tree := .node t539 1369047534 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.loop 30) Tree.nil
theorem t540_ok : t540.ok = true := Tree.ok_node (by decide +kernel) t539_ok rfl
noncomputable def t542 : Tree := .node Tree.nil 1369048694 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t542_ok : t542.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t541 : Tree := .node t540 1369048538 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) t542
theorem t541_ok : t541.ok = true := Tree.ok_node (by decide +kernel) t540_ok t542_ok
noncomputable def t544 : Tree := .node Tree.nil 1369051610 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t544_ok : t544.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t545 : Tree := .node t544 1369052058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t545_ok : t545.ok = true := Tree.ok_node (by decide +kernel) t544_ok rfl
noncomputable def t547 : Tree := .node Tree.nil 1369052586 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t547_ok : t547.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t546 : Tree := .node t545 1369052374 (.app (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t547
theorem t546_ok : t546.ok = true := Tree.ok_node (by decide +kernel) t545_ok t547_ok
noncomputable def t543 : Tree := .node t541 1369051290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t546
theorem t543_ok : t543.ok = true := Tree.ok_node (by decide +kernel) t541_ok t546_ok
noncomputable def t538 : Tree := .node t533 1369022874 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t543
theorem t538_ok : t538.ok = true := Tree.ok_node (by decide +kernel) t533_ok t543_ok
noncomputable def t527 : Tree := .node t517 1368824346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t538
theorem t527_ok : t527.ok = true := Tree.ok_node (by decide +kernel) t517_ok t538_ok
noncomputable def t549 : Tree := .node Tree.nil 1369052826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t549_ok : t549.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t550 : Tree := .node t549 1369053546 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t550_ok : t550.ok = true := Tree.ok_node (by decide +kernel) t549_ok rfl
noncomputable def t552 : Tree := .node Tree.nil 1369054362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t552_ok : t552.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t553 : Tree := .node t552 1369244278 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t553_ok : t553.ok = true := Tree.ok_node (by decide +kernel) t552_ok rfl
noncomputable def t551 : Tree := .node t550 1369053594 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t553
theorem t551_ok : t551.ok = true := Tree.ok_node (by decide +kernel) t550_ok t553_ok
noncomputable def t555 : Tree := .node Tree.nil 1369246874 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t555_ok : t555.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t556 : Tree := .node t555 1369460342 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t556_ok : t556.ok = true := Tree.ok_node (by decide +kernel) t555_ok rfl
noncomputable def t558 : Tree := .node Tree.nil 1369469558 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t558_ok : t558.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t557 : Tree := .node t556 1369461686 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t558
theorem t557_ok : t557.ok = true := Tree.ok_node (by decide +kernel) t556_ok t558_ok
noncomputable def t554 : Tree := .node t551 1369246314 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) t557
theorem t554_ok : t554.ok = true := Tree.ok_node (by decide +kernel) t551_ok t557_ok
noncomputable def t560 : Tree := .node Tree.nil 1369506714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t560_ok : t560.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t561 : Tree := .node t560 1369507482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t561_ok : t561.ok = true := Tree.ok_node (by decide +kernel) t560_ok rfl
noncomputable def t563 : Tree := .node Tree.nil 1369508202 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t563_ok : t563.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t562 : Tree := .node t561 1369507770 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t563
theorem t562_ok : t562.ok = true := Tree.ok_node (by decide +kernel) t561_ok t563_ok
noncomputable def t565 : Tree := .node Tree.nil 1369510554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t565_ok : t565.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t566 : Tree := .node t565 1369511642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t566_ok : t566.ok = true := Tree.ok_node (by decide +kernel) t565_ok rfl
noncomputable def t568 : Tree := .node Tree.nil 1369511786 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t568_ok : t568.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t567 : Tree := .node t566 1369511770 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t568
theorem t567_ok : t567.ok = true := Tree.ok_node (by decide +kernel) t566_ok t568_ok
noncomputable def t564 : Tree := .node t562 1369508250 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t567
theorem t564_ok : t564.ok = true := Tree.ok_node (by decide +kernel) t562_ok t567_ok
noncomputable def t559 : Tree := .node t554 1369505946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t564
theorem t559_ok : t559.ok = true := Tree.ok_node (by decide +kernel) t554_ok t564_ok
noncomputable def t570 : Tree := .node Tree.nil 1369513178 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t570_ok : t570.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t571 : Tree := .node t570 1369513194 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t571_ok : t571.ok = true := Tree.ok_node (by decide +kernel) t570_ok rfl
noncomputable def t573 : Tree := .node Tree.nil 1369515162 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t573_ok : t573.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t574 : Tree := .node t573 1369518806 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t574_ok : t574.ok = true := Tree.ok_node (by decide +kernel) t573_ok rfl
noncomputable def t572 : Tree := .node t571 1369513370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t574
theorem t572_ok : t572.ok = true := Tree.ok_node (by decide +kernel) t571_ok t574_ok
noncomputable def t576 : Tree := .node Tree.nil 1369520490 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t576_ok : t576.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t577 : Tree := .node t576 1369520538 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t577_ok : t577.ok = true := Tree.ok_node (by decide +kernel) t576_ok rfl
noncomputable def t579 : Tree := .node Tree.nil 1369522794 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t579_ok : t579.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t578 : Tree := .node t577 1369522602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t579
theorem t578_ok : t578.ok = true := Tree.ok_node (by decide +kernel) t577_ok t579_ok
noncomputable def t575 : Tree := .node t572 1369519002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t578
theorem t575_ok : t575.ok = true := Tree.ok_node (by decide +kernel) t572_ok t578_ok
noncomputable def t581 : Tree := .node Tree.nil 1369524074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t581_ok : t581.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t582 : Tree := .node t581 1369525462 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t582_ok : t582.ok = true := Tree.ok_node (by decide +kernel) t581_ok rfl
noncomputable def t584 : Tree := .node Tree.nil 1369525866 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t584_ok : t584.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t583 : Tree := .node t582 1369525658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t584
theorem t583_ok : t583.ok = true := Tree.ok_node (by decide +kernel) t582_ok t584_ok
noncomputable def t586 : Tree := .node Tree.nil 1369527126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t586_ok : t586.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t587 : Tree := .node t586 1369527978 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t587_ok : t587.ok = true := Tree.ok_node (by decide +kernel) t586_ok rfl
noncomputable def t589 : Tree := .node Tree.nil 1369528938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t589_ok : t589.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t588 : Tree := .node t587 1369528746 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t589
theorem t588_ok : t588.ok = true := Tree.ok_node (by decide +kernel) t587_ok t589_ok
noncomputable def t585 : Tree := .node t583 1369525914 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t588
theorem t585_ok : t585.ok = true := Tree.ok_node (by decide +kernel) t583_ok t588_ok
noncomputable def t580 : Tree := .node t575 1369522842 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t585
theorem t580_ok : t580.ok = true := Tree.ok_node (by decide +kernel) t575_ok t585_ok
noncomputable def t569 : Tree := .node t559 1369512410 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t580
theorem t569_ok : t569.ok = true := Tree.ok_node (by decide +kernel) t559_ok t580_ok
noncomputable def t548 : Tree := .node t527 1369052778 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t569
theorem t548_ok : t548.ok = true := Tree.ok_node (by decide +kernel) t527_ok t569_ok
noncomputable def t591 : Tree := .node Tree.nil 1369531434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t591_ok : t591.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t592 : Tree := .node t591 1369531606 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t592_ok : t592.ok = true := Tree.ok_node (by decide +kernel) t591_ok rfl
noncomputable def t594 : Tree := .node Tree.nil 1369532010 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t594_ok : t594.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t595 : Tree := .node t594 1369532058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t595_ok : t595.ok = true := Tree.ok_node (by decide +kernel) t594_ok rfl
noncomputable def t593 : Tree := .node t592 1369531818 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t595
theorem t593_ok : t593.ok = true := Tree.ok_node (by decide +kernel) t592_ok t595_ok
noncomputable def t597 : Tree := .node Tree.nil 1369532726 (.app (.lam (.app (.app (.var 1) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t597_ok : t597.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t598 : Tree := .node t597 1369532730 (.app (.lam (.app (.app (.var 0) (.lam (.var 2))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t598_ok : t598.ok = true := Tree.ok_node (by decide +kernel) t597_ok rfl
noncomputable def t600 : Tree := .node Tree.nil 1369532826 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t600_ok : t600.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t599 : Tree := .node t598 1369532778 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t600
theorem t599_ok : t599.ok = true := Tree.ok_node (by decide +kernel) t598_ok t600_ok
noncomputable def t596 : Tree := .node t593 1369532682 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t599
theorem t596_ok : t596.ok = true := Tree.ok_node (by decide +kernel) t593_ok t599_ok
noncomputable def t602 : Tree := .node Tree.nil 1369542810 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t602_ok : t602.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t603 : Tree := .node t602 1369543130 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t603_ok : t603.ok = true := Tree.ok_node (by decide +kernel) t602_ok rfl
noncomputable def t605 : Tree := .node Tree.nil 1369544106 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t605_ok : t605.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t604 : Tree := .node t603 1369543578 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 2))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t605
theorem t604_ok : t604.ok = true := Tree.ok_node (by decide +kernel) t603_ok t605_ok
noncomputable def t607 : Tree := .node Tree.nil 1369544346 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t607_ok : t607.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t608 : Tree := .node t607 1369544970 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t608_ok : t608.ok = true := Tree.ok_node (by decide +kernel) t607_ok rfl
noncomputable def t610 : Tree := .node Tree.nil 1369545114 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t610_ok : t610.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t609 : Tree := .node t608 1369545066 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t610
theorem t609_ok : t609.ok = true := Tree.ok_node (by decide +kernel) t608_ok t610_ok
noncomputable def t606 : Tree := .node t604 1369544298 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t609
theorem t606_ok : t606.ok = true := Tree.ok_node (by decide +kernel) t604_ok t609_ok
noncomputable def t601 : Tree := .node t596 1369542762 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t606
theorem t601_ok : t601.ok = true := Tree.ok_node (by decide +kernel) t596_ok t606_ok
noncomputable def t612 : Tree := .node Tree.nil 1369557610 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t612_ok : t612.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t613 : Tree := .node t612 1369558170 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t613_ok : t613.ok = true := Tree.ok_node (by decide +kernel) t612_ok rfl
noncomputable def t615 : Tree := .node Tree.nil 1372117530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 1)))) [] (.sloop 1 16) Tree.nil
theorem t615_ok : t615.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t616 : Tree := .node t615 1372121626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t616_ok : t616.ok = true := Tree.ok_node (by decide +kernel) t615_ok rfl
noncomputable def t614 : Tree := .node t613 1369709082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t616
theorem t614_ok : t614.ok = true := Tree.ok_node (by decide +kernel) t613_ok t616_ok
noncomputable def t618 : Tree := .node Tree.nil 1372363290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) Tree.nil
theorem t618_ok : t618.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t619 : Tree := .node t618 1372377242 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t619_ok : t619.ok = true := Tree.ok_node (by decide +kernel) t618_ok rfl
noncomputable def t621 : Tree := .node Tree.nil 1372391658 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t621_ok : t621.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t620 : Tree := .node t619 1372391642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) t621
theorem t620_ok : t620.ok = true := Tree.ok_node (by decide +kernel) t619_ok t621_ok
noncomputable def t617 : Tree := .node t614 1372166682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 1)))) [] (.loop 30) t620
theorem t617_ok : t617.ok = true := Tree.ok_node (by decide +kernel) t614_ok t620_ok
noncomputable def t623 : Tree := .node Tree.nil 1373182490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.var 1)))) [] (.loop 30) Tree.nil
theorem t623_ok : t623.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t624 : Tree := .node t623 1380215322 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t624_ok : t624.ok = true := Tree.ok_node (by decide +kernel) t623_ok rfl
noncomputable def t626 : Tree := .node Tree.nil 1380353178 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t626_ok : t626.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t625 : Tree := .node t624 1380227610 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.var 0))) [] (.loop 30) t626
theorem t625_ok : t625.ok = true := Tree.ok_node (by decide +kernel) t624_ok t626_ok
noncomputable def t628 : Tree := .node Tree.nil 1394791962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.var 1))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t628_ok : t628.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t629 : Tree := .node t628 1394842138 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t629_ok : t629.ok = true := Tree.ok_node (by decide +kernel) t628_ok rfl
noncomputable def t631 : Tree := .node Tree.nil 1411979802 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t631_ok : t631.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t630 : Tree := .node t629 1410996762 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t631
theorem t630_ok : t630.ok = true := Tree.ok_node (by decide +kernel) t629_ok t631_ok
noncomputable def t627 : Tree := .node t625 1380522522 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.var 0))) [] (.loop 30) t630
theorem t627_ok : t627.ok = true := Tree.ok_node (by decide +kernel) t625_ok t630_ok
noncomputable def t622 : Tree := .node t617 1372391834 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t627
theorem t622_ok : t622.ok = true := Tree.ok_node (by decide +kernel) t617_ok t627_ok
noncomputable def t611 : Tree := .node t601 1369557402 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t622
theorem t611_ok : t611.ok = true := Tree.ok_node (by decide +kernel) t601_ok t622_ok
noncomputable def t633 : Tree := .node Tree.nil 1449728538 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.app (.var 0) (.var 0)) (.var 0))) [] (.loop 30) Tree.nil
theorem t633_ok : t633.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t634 : Tree := .node t633 1452307994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t634_ok : t634.ok = true := Tree.ok_node (by decide +kernel) t633_ok rfl
noncomputable def t636 : Tree := .node Tree.nil 1452382746 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.app (.var 0) (.var 0))) [] (.spine 1 30) Tree.nil
theorem t636_ok : t636.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t637 : Tree := .node t636 1452384618 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t637_ok : t637.ok = true := Tree.ok_node (by decide +kernel) t636_ok rfl
noncomputable def t635 : Tree := .node t634 1452370458 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.app (.var 0) (.var 0))) [] (.loop 30) t637
theorem t635_ok : t635.ok = true := Tree.ok_node (by decide +kernel) t634_ok t637_ok
noncomputable def t639 : Tree := .node Tree.nil 1452874266 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t639_ok : t639.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t640 : Tree := .node t639 1493298714 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t640_ok : t640.ok = true := Tree.ok_node (by decide +kernel) t639_ok rfl
noncomputable def t642 : Tree := .node Tree.nil 1493595674 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t642_ok : t642.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t641 : Tree := .node t640 1493555738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0, 0] [0]) t642
theorem t641_ok : t641.ok = true := Tree.ok_node (by decide +kernel) t640_ok t642_ok
noncomputable def t638 : Tree := .node t635 1452384666 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) t641
theorem t638_ok : t638.ok = true := Tree.ok_node (by decide +kernel) t635_ok t641_ok
noncomputable def t644 : Tree := .node Tree.nil 1493655914 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t644_ok : t644.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t645 : Tree := .node t644 1493655962 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t645_ok : t645.ok = true := Tree.ok_node (by decide +kernel) t644_ok rfl
noncomputable def t647 : Tree := .node Tree.nil 1494260250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t647_ok : t647.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t646 : Tree := .node t645 1493768730 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) (.var 0)) [] (.loop 30) t647
theorem t646_ok : t646.ok = true := Tree.ok_node (by decide +kernel) t645_ok t647_ok
noncomputable def t649 : Tree := .node Tree.nil 1494456858 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) (.var 0)) [] (.spine 1 30) Tree.nil
theorem t649_ok : t649.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t650 : Tree := .node t649 1494592026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t650_ok : t650.ok = true := Tree.ok_node (by decide +kernel) t649_ok rfl
noncomputable def t652 : Tree := .node Tree.nil 1494653466 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t652_ok : t652.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t651 : Tree := .node t650 1494641178 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.var 0)) [] (.loop 30) t652
theorem t651_ok : t651.ok = true := Tree.ok_node (by decide +kernel) t650_ok t652_ok
noncomputable def t648 : Tree := .node t646 1494342170 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.var 0)) [] (.loop 30) t651
theorem t648_ok : t648.ok = true := Tree.ok_node (by decide +kernel) t646_ok t651_ok
noncomputable def t643 : Tree := .node t638 1493655670 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t648
theorem t643_ok : t643.ok = true := Tree.ok_node (by decide +kernel) t638_ok t648_ok
noncomputable def t654 : Tree := .node Tree.nil 1494655338 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t654_ok : t654.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t655 : Tree := .node t654 1494655386 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [0] (.spine 2 30) Tree.nil
theorem t655_ok : t655.ok = true := Tree.ok_node (by decide +kernel) t654_ok rfl
noncomputable def t657 : Tree := .node Tree.nil 1494850074 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t657_ok : t657.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t658 : Tree := .node t657 1494851702 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t658_ok : t658.ok = true := Tree.ok_node (by decide +kernel) t657_ok rfl
noncomputable def t656 : Tree := .node t655 1494837786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.var 0)) [] (.loop 30) t658
theorem t656_ok : t656.ok = true := Tree.ok_node (by decide +kernel) t655_ok t658_ok
noncomputable def t660 : Tree := .node Tree.nil 1494851994 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t660_ok : t660.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t661 : Tree := .node t660 1494864026 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t661_ok : t661.ok = true := Tree.ok_node (by decide +kernel) t660_ok rfl
noncomputable def t663 : Tree := .node Tree.nil 1494880730 (.app (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t663_ok : t663.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t662 : Tree := .node t661 1494880410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t663
theorem t662_ok : t662.ok = true := Tree.ok_node (by decide +kernel) t661_ok t663_ok
noncomputable def t659 : Tree := .node t656 1494851946 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [0, 0] (.spine 3 30) t662
theorem t659_ok : t659.ok = true := Tree.ok_node (by decide +kernel) t656_ok t662_ok
noncomputable def t665 : Tree := .node Tree.nil 1494881898 (.app (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t665_ok : t665.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t666 : Tree := .node t665 1494881946 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t666_ok : t666.ok = true := Tree.ok_node (by decide +kernel) t665_ok rfl
noncomputable def t668 : Tree := .node Tree.nil 1494882714 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t668_ok : t668.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t667 : Tree := .node t666 1494882666 (.app (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t668
theorem t667_ok : t667.ok = true := Tree.ok_node (by decide +kernel) t666_ok t668_ok
noncomputable def t670 : Tree := .node Tree.nil 1502639642 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t670_ok : t670.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t671 : Tree := .node t670 1502702106 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t671_ok : t671.ok = true := Tree.ok_node (by decide +kernel) t670_ok rfl
noncomputable def t673 : Tree := .node Tree.nil 1502716266 (.app (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t673_ok : t673.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t672 : Tree := .node t671 1502714394 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t673
theorem t672_ok : t672.ok = true := Tree.ok_node (by decide +kernel) t671_ok t673_ok
noncomputable def t669 : Tree := .node t667 1500060186 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) (.var 0)) [] (.loop 30) t672
theorem t669_ok : t669.ok = true := Tree.ok_node (by decide +kernel) t667_ok t672_ok
noncomputable def t664 : Tree := .node t659 1494881706 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t669
theorem t664_ok : t664.ok = true := Tree.ok_node (by decide +kernel) t659_ok t669_ok
noncomputable def t653 : Tree := .node t643 1494655094 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) t664
theorem t653_ok : t653.ok = true := Tree.ok_node (by decide +kernel) t643_ok t664_ok
noncomputable def t632 : Tree := .node t611 1437145626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.app (.var 0) (.var 0)))) [] (.loop 30) t653
theorem t632_ok : t632.ok = true := Tree.ok_node (by decide +kernel) t611_ok t653_ok
noncomputable def t590 : Tree := .node t548 1369528986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t632
theorem t590_ok : t590.ok = true := Tree.ok_node (by decide +kernel) t548_ok t632_ok
noncomputable def t506 : Tree := .node t422 1365905882 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t590
theorem t506_ok : t506.ok = true := Tree.ok_node (by decide +kernel) t422_ok t590_ok
noncomputable def t337 : Tree := .node t168 685316634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.var 0)))) [] (.loop 30) t506
theorem t337_ok : t337.ok = true := Tree.ok_node (by decide +kernel) t168_ok t506_ok
noncomputable def t675 : Tree := .node Tree.nil 1503205914 (.app (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t675_ok : t675.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t676 : Tree := .node t675 2685999642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t676_ok : t676.ok = true := Tree.ok_node (by decide +kernel) t675_ok rfl
noncomputable def t678 : Tree := .node Tree.nil 2688151066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t678_ok : t678.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t679 : Tree := .node t678 2692986394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t679_ok : t679.ok = true := Tree.ok_node (by decide +kernel) t678_ok rfl
noncomputable def t677 : Tree := .node t676 2687464986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 1) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) t679
theorem t677_ok : t677.ok = true := Tree.ok_node (by decide +kernel) t676_ok t679_ok
noncomputable def t681 : Tree := .node Tree.nil 2693486106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t681_ok : t681.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t682 : Tree := .node t681 2693584410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t682_ok : t682.ok = true := Tree.ok_node (by decide +kernel) t681_ok rfl
noncomputable def t684 : Tree := .node Tree.nil 2693620074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t684_ok : t684.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t683 : Tree := .node t682 2693619830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t684
theorem t683_ok : t683.ok = true := Tree.ok_node (by decide +kernel) t682_ok t684_ok
noncomputable def t680 : Tree := .node t677 2693166618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 1))))))) [] (.loop 30) t683
theorem t680_ok : t680.ok = true := Tree.ok_node (by decide +kernel) t677_ok t683_ok
noncomputable def t686 : Tree := .node Tree.nil 2693756442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t686_ok : t686.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t687 : Tree := .node t686 2695059994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) Tree.nil
theorem t687_ok : t687.ok = true := Tree.ok_node (by decide +kernel) t686_ok rfl
noncomputable def t689 : Tree := .node Tree.nil 2695813658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) Tree.nil
theorem t689_ok : t689.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t690 : Tree := .node t689 2696132122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t690_ok : t690.ok = true := Tree.ok_node (by decide +kernel) t689_ok rfl
noncomputable def t688 : Tree := .node t687 2695812634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t690
theorem t688_ok : t688.ok = true := Tree.ok_node (by decide +kernel) t687_ok t690_ok
noncomputable def t692 : Tree := .node Tree.nil 2696534554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1)))))) [0, 0, 0, 1, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t692_ok : t692.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t693 : Tree := .node t692 2696574490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t693_ok : t693.ok = true := Tree.ok_node (by decide +kernel) t692_ok rfl
noncomputable def t695 : Tree := .node Tree.nil 2696624666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t695_ok : t695.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t694 : Tree := .node t693 2696623642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t695
theorem t694_ok : t694.ok = true := Tree.ok_node (by decide +kernel) t693_ok t695_ok
noncomputable def t691 : Tree := .node t688 2696312346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0)))))) [] (.loop 30) t694
theorem t691_ok : t691.ok = true := Tree.ok_node (by decide +kernel) t688_ok t694_ok
noncomputable def t685 : Tree := .node t680 2693620122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t691
theorem t685_ok : t685.ok = true := Tree.ok_node (by decide +kernel) t680_ok t691_ok
noncomputable def t697 : Tree := .node Tree.nil 2696634730 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t697_ok : t697.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t698 : Tree := .node t697 2696634778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t698_ok : t698.ok = true := Tree.ok_node (by decide +kernel) t697_ok rfl
noncomputable def t700 : Tree := .node Tree.nil 2697568666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t700_ok : t700.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t701 : Tree := .node t700 2697704986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t701_ok : t701.ok = true := Tree.ok_node (by decide +kernel) t700_ok rfl
noncomputable def t699 : Tree := .node t698 2697516570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.var 0))))) [] (.loop 30) t701
theorem t699_ok : t699.ok = true := Tree.ok_node (by decide +kernel) t698_ok t701_ok
noncomputable def t703 : Tree := .node Tree.nil 2697885210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t703_ok : t703.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t704 : Tree := .node t703 2697889354 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t704_ok : t704.ok = true := Tree.ok_node (by decide +kernel) t703_ok rfl
noncomputable def t706 : Tree := .node Tree.nil 2698032282 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t706_ok : t706.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t705 : Tree := .node t704 2698028698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t706
theorem t705_ok : t705.ok = true := Tree.ok_node (by decide +kernel) t704_ok t706_ok
noncomputable def t702 : Tree := .node t699 2697792666 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t705
theorem t702_ok : t702.ok = true := Tree.ok_node (by decide +kernel) t699_ok t705_ok
noncomputable def t708 : Tree := .node Tree.nil 2699341978 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 0))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t708_ok : t708.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t709 : Tree := .node t708 2699418138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t709_ok : t709.ok = true := Tree.ok_node (by decide +kernel) t708_ok rfl
noncomputable def t711 : Tree := .node Tree.nil 2699518070 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t711_ok : t711.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t710 : Tree := .node t709 2699458074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1))))) [] (.loop 30) t711
theorem t710_ok : t710.ok = true := Tree.ok_node (by decide +kernel) t709_ok t711_ok
noncomputable def t713 : Tree := .node Tree.nil 2699518362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t713_ok : t713.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t714 : Tree := .node t713 2699631130 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t714_ok : t714.ok = true := Tree.ok_node (by decide +kernel) t713_ok rfl
noncomputable def t716 : Tree := .node Tree.nil 2699824758 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t716_ok : t716.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t715 : Tree := .node t714 2699824054 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t716
theorem t715_ok : t715.ok = true := Tree.ok_node (by decide +kernel) t714_ok t716_ok
noncomputable def t712 : Tree := .node t710 2699518314 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t715
theorem t712_ok : t712.ok = true := Tree.ok_node (by decide +kernel) t710_ok t715_ok
noncomputable def t707 : Tree := .node t702 2698582554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 0))))) [] (.loop 30) t712
theorem t707_ok : t707.ok = true := Tree.ok_node (by decide +kernel) t702_ok t712_ok
noncomputable def t696 : Tree := .node t685 2696634486 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) t707
theorem t696_ok : t696.ok = true := Tree.ok_node (by decide +kernel) t685_ok t707_ok
noncomputable def t718 : Tree := .node Tree.nil 2710599194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t718_ok : t718.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t719 : Tree := .node t718 2710661658 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 1)))) [] (.spine 1 30) Tree.nil
theorem t719_ok : t719.ok = true := Tree.ok_node (by decide +kernel) t718_ok rfl
noncomputable def t721 : Tree := .node Tree.nil 2710675818 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t721_ok : t721.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t722 : Tree := .node t721 2710675866 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t722_ok : t722.ok = true := Tree.ok_node (by decide +kernel) t721_ok rfl
noncomputable def t720 : Tree := .node t719 2710673946 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 1)))) [] (.spine 1 30) t722
theorem t720_ok : t720.ok = true := Tree.ok_node (by decide +kernel) t719_ok t722_ok
noncomputable def t724 : Tree := .node Tree.nil 2718407194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3))))))) [] (.loop 30) Tree.nil
theorem t724_ok : t724.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t725 : Tree := .node t724 2718800410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t725_ok : t725.ok = true := Tree.ok_node (by decide +kernel) t724_ok rfl
noncomputable def t727 : Tree := .node Tree.nil 2719574554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t727_ok : t727.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t726 : Tree := .node t725 2718865946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) t727
theorem t726_ok : t726.ok = true := Tree.ok_node (by decide +kernel) t725_ok t727_ok
noncomputable def t723 : Tree := .node t720 2718013978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) t726
theorem t723_ok : t723.ok = true := Tree.ok_node (by decide +kernel) t720_ok t726_ok
noncomputable def t729 : Tree := .node Tree.nil 2719588470 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t729_ok : t729.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t730 : Tree := .node t729 2719588714 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t730_ok : t730.ok = true := Tree.ok_node (by decide +kernel) t729_ok rfl
noncomputable def t732 : Tree := .node Tree.nil 2720225818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t732_ok : t732.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t731 : Tree := .node t730 2719588762 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0] (.spine 1 30) t732
theorem t731_ok : t731.ok = true := Tree.ok_node (by decide +kernel) t730_ok t732_ok
noncomputable def t734 : Tree := .node Tree.nil 2720246298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t734_ok : t734.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t735 : Tree := .node t734 2720324122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.lam (.var 0)))))] [] 0) Tree.nil
theorem t735_ok : t735.ok = true := Tree.ok_node (by decide +kernel) t734_ok rfl
noncomputable def t737 : Tree := .node Tree.nil 2720373274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t737_ok : t737.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t736 : Tree := .node t735 2720328218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) t737
theorem t736_ok : t736.ok = true := Tree.ok_node (by decide +kernel) t735_ok t737_ok
noncomputable def t733 : Tree := .node t731 2720229914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))))) [] (.sloop 1 16) t736
theorem t733_ok : t733.ok = true := Tree.ok_node (by decide +kernel) t731_ok t736_ok
noncomputable def t728 : Tree := .node t723 2719586842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) t733
theorem t728_ok : t728.ok = true := Tree.ok_node (by decide +kernel) t723_ok t733_ok
noncomputable def t739 : Tree := .node Tree.nil 2720438810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t739_ok : t739.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t740 : Tree := .node t739 2720639514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))) [] (.sloop 1 16) Tree.nil
theorem t740_ok : t740.ok = true := Tree.ok_node (by decide +kernel) t739_ok rfl
noncomputable def t742 : Tree := .node Tree.nil 2721212954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t742_ok : t742.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t743 : Tree := .node t742 2721356314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t743_ok : t743.ok = true := Tree.ok_node (by decide +kernel) t742_ok rfl
noncomputable def t741 : Tree := .node t740 2720979482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1))))))) [] (.loop 30) t743
theorem t741_ok : t741.ok = true := Tree.ok_node (by decide +kernel) t740_ok t743_ok
noncomputable def t745 : Tree := .node Tree.nil 2721384666 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t745_ok : t745.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t746 : Tree := .node t745 2721384682 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t746_ok : t746.ok = true := Tree.ok_node (by decide +kernel) t745_ok rfl
noncomputable def t748 : Tree := .node Tree.nil 2721385066 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t748_ok : t748.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t747 : Tree := .node t746 2721384858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t748
theorem t747_ok : t747.ok = true := Tree.ok_node (by decide +kernel) t746_ok t748_ok
noncomputable def t744 : Tree := .node t741 2721370266 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t747
theorem t744_ok : t744.ok = true := Tree.ok_node (by decide +kernel) t741_ok t747_ok
noncomputable def t750 : Tree := .node Tree.nil 2721454618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t750_ok : t750.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t751 : Tree := .node t750 2721481882 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t751_ok : t751.ok = true := Tree.ok_node (by decide +kernel) t750_ok rfl
noncomputable def t753 : Tree := .node Tree.nil 2721716762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t753_ok : t753.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t752 : Tree := .node t751 2721700378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) t753
theorem t752_ok : t752.ok = true := Tree.ok_node (by decide +kernel) t751_ok t753_ok
noncomputable def t755 : Tree := .node Tree.nil 2722683418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t755_ok : t755.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t756 : Tree := .node t755 2722687514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t756_ok : t756.ok = true := Tree.ok_node (by decide +kernel) t755_ok rfl
noncomputable def t758 : Tree := .node Tree.nil 2722929178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t758_ok : t758.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t757 : Tree := .node t756 2722732570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0))))) [] (.loop 30) t758
theorem t757_ok : t757.ok = true := Tree.ok_node (by decide +kernel) t756_ok t758_ok
noncomputable def t754 : Tree := .node t752 2721744026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t757
theorem t754_ok : t754.ok = true := Tree.ok_node (by decide +kernel) t752_ok t757_ok
noncomputable def t749 : Tree := .node t744 2721385626 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t754
theorem t749_ok : t749.ok = true := Tree.ok_node (by decide +kernel) t744_ok t754_ok
noncomputable def t738 : Tree := .node t728 2720426522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))))) [] (.loop 30) t749
theorem t738_ok : t738.ok = true := Tree.ok_node (by decide +kernel) t728_ok t749_ok
noncomputable def t717 : Tree := .node t696 2699829658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t738
theorem t717_ok : t717.ok = true := Tree.ok_node (by decide +kernel) t696_ok t738_ok
noncomputable def t760 : Tree := .node Tree.nil 2722957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t760_ok : t760.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t761 : Tree := .node t760 2722957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t761_ok : t761.ok = true := Tree.ok_node (by decide +kernel) t760_ok rfl
noncomputable def t763 : Tree := .node Tree.nil 2724489754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t763_ok : t763.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t764 : Tree := .node t763 2724502042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t764_ok : t764.ok = true := Tree.ok_node (by decide +kernel) t763_ok rfl
noncomputable def t762 : Tree := .node t761 2722957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t764
theorem t762_ok : t762.ok = true := Tree.ok_node (by decide +kernel) t761_ok t764_ok
noncomputable def t766 : Tree := .node Tree.nil 2724796954 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t766_ok : t766.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t767 : Tree := .node t766 2726717978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t767_ok : t767.ok = true := Tree.ok_node (by decide +kernel) t766_ok rfl
noncomputable def t769 : Tree := .node Tree.nil 2727647770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))), (1, (.app (.lam (.ref 1)) (.lam (.var 0))))] [] 0) Tree.nil
theorem t769_ok : t769.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t768 : Tree := .node t767 2726730266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1))))))) [] (.loop 30) t769
theorem t768_ok : t768.ok = true := Tree.ok_node (by decide +kernel) t767_ok t769_ok
noncomputable def t765 : Tree := .node t762 2724627610 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t768
theorem t765_ok : t765.ok = true := Tree.ok_node (by decide +kernel) t762_ok t768_ok
noncomputable def t771 : Tree := .node Tree.nil 2728008218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1)))))] [] 0) Tree.nil
theorem t771_ok : t771.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t772 : Tree := .node t771 2728035482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t772_ok : t772.ok = true := Tree.ok_node (by decide +kernel) t771_ok rfl
noncomputable def t774 : Tree := .node Tree.nil 2731692186 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t774_ok : t774.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t773 : Tree := .node t772 2731678234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t774
theorem t773_ok : t773.ok = true := Tree.ok_node (by decide +kernel) t772_ok t774_ok
noncomputable def t776 : Tree := .node Tree.nil 2731806326 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t776_ok : t776.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t777 : Tree := .node t776 2731811226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t777_ok : t777.ok = true := Tree.ok_node (by decide +kernel) t776_ok rfl
noncomputable def t779 : Tree := .node Tree.nil 2736888346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t779_ok : t779.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t778 : Tree := .node t777 2736803994 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) t779
theorem t778_ok : t778.ok = true := Tree.ok_node (by decide +kernel) t777_ok t779_ok
noncomputable def t775 : Tree := .node t773 2731805622 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t778
theorem t775_ok : t775.ok = true := Tree.ok_node (by decide +kernel) t773_ok t778_ok
noncomputable def t770 : Tree := .node t765 2727661722 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t775
theorem t770_ok : t770.ok = true := Tree.ok_node (by decide +kernel) t765_ok t775_ok
noncomputable def t781 : Tree := .node Tree.nil 2736902298 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t781_ok : t781.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t782 : Tree := .node t781 2736941594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 1))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t782_ok : t782.ok = true := Tree.ok_node (by decide +kernel) t781_ok rfl
noncomputable def t784 : Tree := .node Tree.nil 2737084954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t784_ok : t784.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t785 : Tree := .node t784 2737111670 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t785_ok : t785.ok = true := Tree.ok_node (by decide +kernel) t784_ok rfl
noncomputable def t783 : Tree := .node t782 2737000602 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t785
theorem t783_ok : t783.ok = true := Tree.ok_node (by decide +kernel) t782_ok t785_ok
noncomputable def t787 : Tree := .node Tree.nil 2737113498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t787_ok : t787.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t788 : Tree := .node t787 2737113706 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t788_ok : t788.ok = true := Tree.ok_node (by decide +kernel) t787_ok rfl
noncomputable def t790 : Tree := .node Tree.nil 2737210522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t790_ok : t790.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t789 : Tree := .node t788 2737114266 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t790
theorem t789_ok : t789.ok = true := Tree.ok_node (by decide +kernel) t788_ok t790_ok
noncomputable def t786 : Tree := .node t783 2737113322 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t789
theorem t786_ok : t786.ok = true := Tree.ok_node (by decide +kernel) t783_ok t789_ok
noncomputable def t792 : Tree := .node Tree.nil 2737983642 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t792_ok : t792.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t793 : Tree := .node t792 2738097078 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t793_ok : t793.ok = true := Tree.ok_node (by decide +kernel) t792_ok rfl
noncomputable def t795 : Tree := .node Tree.nil 2738102682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t795_ok : t795.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t794 : Tree := .node t793 2738097782 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t795
theorem t794_ok : t794.ok = true := Tree.ok_node (by decide +kernel) t793_ok t795_ok
noncomputable def t797 : Tree := .node Tree.nil 2738917238 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t797_ok : t797.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t798 : Tree := .node t797 2738925270 (.app (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t798_ok : t798.ok = true := Tree.ok_node (by decide +kernel) t797_ok rfl
noncomputable def t800 : Tree := .node Tree.nil 2738926518 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t800_ok : t800.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t799 : Tree := .node t798 2738925274 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t800
theorem t799_ok : t799.ok = true := Tree.ok_node (by decide +kernel) t798_ok t800_ok
noncomputable def t796 : Tree := .node t794 2738103450 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t799
theorem t796_ok : t796.ok = true := Tree.ok_node (by decide +kernel) t794_ok t799_ok
noncomputable def t791 : Tree := .node t786 2737393818 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t796
theorem t791_ok : t791.ok = true := Tree.ok_node (by decide +kernel) t786_ok t796_ok
noncomputable def t780 : Tree := .node t770 2736890218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t791
theorem t780_ok : t780.ok = true := Tree.ok_node (by decide +kernel) t770_ok t791_ok
noncomputable def t802 : Tree := .node Tree.nil 2738928090 (.app (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t802_ok : t802.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t803 : Tree := .node t802 2738928246 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t803_ok : t803.ok = true := Tree.ok_node (by decide +kernel) t802_ok rfl
noncomputable def t805 : Tree := .node Tree.nil 2738928442 (.app (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t805_ok : t805.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t806 : Tree := .node t805 2738932662 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t806_ok : t806.ok = true := Tree.ok_node (by decide +kernel) t805_ok rfl
noncomputable def t804 : Tree := .node t803 2738928438 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t806
theorem t804_ok : t804.ok = true := Tree.ok_node (by decide +kernel) t803_ok t806_ok
noncomputable def t808 : Tree := .node Tree.nil 2738939354 (.app (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t808_ok : t808.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t809 : Tree := .node t808 2738939510 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t809_ok : t809.ok = true := Tree.ok_node (by decide +kernel) t808_ok rfl
noncomputable def t811 : Tree := .node Tree.nil 2739013530 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t811_ok : t811.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t810 : Tree := .node t809 2739011994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t811
theorem t810_ok : t810.ok = true := Tree.ok_node (by decide +kernel) t809_ok t811_ok
noncomputable def t807 : Tree := .node t804 2738933366 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t810
theorem t807_ok : t807.ok = true := Tree.ok_node (by decide +kernel) t804_ok t810_ok
noncomputable def t813 : Tree := .node Tree.nil 2739015322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t813_ok : t813.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t814 : Tree := .node t813 2739018090 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t814_ok : t814.ok = true := Tree.ok_node (by decide +kernel) t813_ok rfl
noncomputable def t816 : Tree := .node Tree.nil 2739021210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t816_ok : t816.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t815 : Tree := .node t814 2739018138 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t816
theorem t815_ok : t815.ok = true := Tree.ok_node (by decide +kernel) t814_ok t816_ok
noncomputable def t818 : Tree := .node Tree.nil 2739023578 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t818_ok : t818.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t819 : Tree := .node t818 2739026394 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t819_ok : t819.ok = true := Tree.ok_node (by decide +kernel) t818_ok rfl
noncomputable def t821 : Tree := .node Tree.nil 2739030634 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t821_ok : t821.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t820 : Tree := .node t819 2739030426 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t821
theorem t820_ok : t820.ok = true := Tree.ok_node (by decide +kernel) t819_ok t821_ok
noncomputable def t817 : Tree := .node t815 2739021466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t820
theorem t817_ok : t817.ok = true := Tree.ok_node (by decide +kernel) t815_ok t820_ok
noncomputable def t812 : Tree := .node t807 2739015066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t817
theorem t812_ok : t812.ok = true := Tree.ok_node (by decide +kernel) t807_ok t817_ok
noncomputable def t823 : Tree := .node Tree.nil 2739037338 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t823_ok : t823.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t824 : Tree := .node t823 2739045994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t824_ok : t824.ok = true := Tree.ok_node (by decide +kernel) t823_ok rfl
noncomputable def t826 : Tree := .node Tree.nil 2739085722 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t826_ok : t826.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t827 : Tree := .node t826 2760432154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t827_ok : t827.ok = true := Tree.ok_node (by decide +kernel) t826_ok rfl
noncomputable def t825 : Tree := .node t824 2739046042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t827
theorem t825_ok : t825.ok = true := Tree.ok_node (by decide +kernel) t824_ok t827_ok
noncomputable def t829 : Tree := .node Tree.nil 2760481306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t829_ok : t829.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t830 : Tree := .node t829 2760534554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t830_ok : t830.ok = true := Tree.ok_node (by decide +kernel) t829_ok rfl
noncomputable def t832 : Tree := .node Tree.nil 2760691866 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t832_ok : t832.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t831 : Tree := .node t830 2760677914 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t832
theorem t831_ok : t831.ok = true := Tree.ok_node (by decide +kernel) t830_ok t832_ok
noncomputable def t828 : Tree := .node t825 2760436250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) t831
theorem t828_ok : t828.ok = true := Tree.ok_node (by decide +kernel) t825_ok t831_ok
noncomputable def t834 : Tree := .node Tree.nil 2760706666 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t834_ok : t834.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t835 : Tree := .node t834 2760707226 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t835_ok : t835.ok = true := Tree.ok_node (by decide +kernel) t834_ok rfl
noncomputable def t837 : Tree := .node Tree.nil 5369305626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t837_ok : t837.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t836 : Tree := .node t835 2832257178 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t837
theorem t836_ok : t836.ok = true := Tree.ok_node (by decide +kernel) t835_ok t837_ok
noncomputable def t839 : Tree := .node Tree.nil 5373554202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t839_ok : t839.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t840 : Tree := .node t839 5374930458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.app (.var 2) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t840_ok : t840.ok = true := Tree.ok_node (by decide +kernel) t839_ok rfl
noncomputable def t842 : Tree := .node Tree.nil 5376270746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t842_ok : t842.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t841 : Tree := .node t840 5375597082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t842
theorem t841_ok : t841.ok = true := Tree.ok_node (by decide +kernel) t840_ok t842_ok
noncomputable def t838 : Tree := .node t836 5372451354 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 2)))))) [] (.loop 30) t841
theorem t838_ok : t838.ok = true := Tree.ok_node (by decide +kernel) t836_ok t841_ok
noncomputable def t833 : Tree := .node t828 2760706458 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t838
theorem t833_ok : t833.ok = true := Tree.ok_node (by decide +kernel) t828_ok t838_ok
noncomputable def t822 : Tree := .node t812 2739031194 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t833
theorem t822_ok : t822.ok = true := Tree.ok_node (by decide +kernel) t812_ok t833_ok
noncomputable def t801 : Tree := .node t780 2738927222 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t822
theorem t801_ok : t801.ok = true := Tree.ok_node (by decide +kernel) t780_ok t822_ok
noncomputable def t759 : Tree := .node t717 2722943130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t801
theorem t759_ok : t759.ok = true := Tree.ok_node (by decide +kernel) t717_ok t801_ok
noncomputable def t844 : Tree := .node Tree.nil 5376699930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t844_ok : t844.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t845 : Tree := .node t844 5376803994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t845_ok : t845.ok = true := Tree.ok_node (by decide +kernel) t844_ok rfl
noncomputable def t847 : Tree := .node Tree.nil 5378239002 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.lam (.var 0))))) [] (.spine 1 30) Tree.nil
theorem t847_ok : t847.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t848 : Tree := .node t847 5378251290 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.spine 1 30) Tree.nil
theorem t848_ok : t848.ok = true := Tree.ok_node (by decide +kernel) t847_ok rfl
noncomputable def t846 : Tree := .node t845 5378176538 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t848
theorem t846_ok : t846.ok = true := Tree.ok_node (by decide +kernel) t845_ok t848_ok
noncomputable def t850 : Tree := .node Tree.nil 5378253210 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t850_ok : t850.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t851 : Tree := .node t850 5385647642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t851_ok : t851.ok = true := Tree.ok_node (by decide +kernel) t850_ok rfl
noncomputable def t853 : Tree := .node Tree.nil 5386974746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.rcyc [0, 1] [0, 0]) Tree.nil
theorem t853_ok : t853.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t852 : Tree := .node t851 5386434074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 2))))))) [] (.loop 30) t853
theorem t852_ok : t852.ok = true := Tree.ok_node (by decide +kernel) t851_ok t853_ok
noncomputable def t849 : Tree := .node t846 5378253162 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t852
theorem t849_ok : t849.ok = true := Tree.ok_node (by decide +kernel) t846_ok t852_ok
noncomputable def t855 : Tree := .node Tree.nil 5387220506 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t855_ok : t855.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t856 : Tree := .node t855 5387376154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t856_ok : t856.ok = true := Tree.ok_node (by decide +kernel) t855_ok rfl
noncomputable def t858 : Tree := .node Tree.nil 5388006938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t858_ok : t858.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t859 : Tree := .node t858 5388066934 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t859_ok : t859.ok = true := Tree.ok_node (by decide +kernel) t858_ok rfl
noncomputable def t857 : Tree := .node t856 5387967002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.lam (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] []) t859
theorem t857_ok : t857.ok = true := Tree.ok_node (by decide +kernel) t856_ok t859_ok
noncomputable def t861 : Tree := .node Tree.nil 5388067226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t861_ok : t861.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t862 : Tree := .node t861 5388179994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t862_ok : t862.ok = true := Tree.ok_node (by decide +kernel) t861_ok rfl
noncomputable def t864 : Tree := .node Tree.nil 5390326298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t864_ok : t864.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t863 : Tree := .node t862 5390120474 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t864
theorem t863_ok : t863.ok = true := Tree.ok_node (by decide +kernel) t862_ok t864_ok
noncomputable def t860 : Tree := .node t857 5388067178 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t863
theorem t860_ok : t860.ok = true := Tree.ok_node (by decide +kernel) t857_ok t863_ok
noncomputable def t854 : Tree := .node t849 5387196954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t860
theorem t854_ok : t854.ok = true := Tree.ok_node (by decide +kernel) t849_ok t860_ok
noncomputable def t866 : Tree := .node Tree.nil 5391627802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t866_ok : t866.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t867 : Tree := .node t866 5392408986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t867_ok : t867.ok = true := Tree.ok_node (by decide +kernel) t866_ok rfl
noncomputable def t869 : Tree := .node Tree.nil 5393069594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t869_ok : t869.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t870 : Tree := .node t869 5393226266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t870_ok : t870.ok = true := Tree.ok_node (by decide +kernel) t869_ok rfl
noncomputable def t868 : Tree := .node t867 5392438938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t870
theorem t868_ok : t868.ok = true := Tree.ok_node (by decide +kernel) t867_ok t870_ok
noncomputable def t872 : Tree := .node Tree.nil 5393249818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t872_ok : t872.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t873 : Tree := .node t872 5393253530 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t873_ok : t873.ok = true := Tree.ok_node (by decide +kernel) t872_ok rfl
noncomputable def t875 : Tree := .node Tree.nil 5395084826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.lam (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t875_ok : t875.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t874 : Tree := .node t873 5394964890 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.loop 30) t875
theorem t874_ok : t874.ok = true := Tree.ok_node (by decide +kernel) t873_ok t875_ok
noncomputable def t871 : Tree := .node t868 5393238554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t874
theorem t871_ok : t871.ok = true := Tree.ok_node (by decide +kernel) t868_ok t874_ok
noncomputable def t877 : Tree := .node Tree.nil 5395161498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0))))) [] (.reg [(1, (.lam (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.lam (.ref 1))) (.var 0))) (.ref 1))), (2, (.lam (.ref 1))), (0, (.app (.app (.ref 1) (.ref 2)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.lam (.ref 2))) (.var 0))) (.ref 1))), (2, (.lam (.ref 2)))] [] 0) Tree.nil
theorem t877_ok : t877.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t878 : Tree := .node t877 5395358106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t878_ok : t878.ok = true := Tree.ok_node (by decide +kernel) t877_ok rfl
noncomputable def t880 : Tree := .node Tree.nil 5395580726 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t880_ok : t880.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t879 : Tree := .node t878 5395554714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) t880
theorem t879_ok : t879.ok = true := Tree.ok_node (by decide +kernel) t878_ok t880_ok
noncomputable def t882 : Tree := .node Tree.nil 5395585290 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t882_ok : t882.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t883 : Tree := .node t882 5395585386 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t883_ok : t883.ok = true := Tree.ok_node (by decide +kernel) t882_ok rfl
noncomputable def t885 : Tree := .node Tree.nil 5395778714 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t885_ok : t885.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t884 : Tree := .node t883 5395585434 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t885
theorem t884_ok : t884.ok = true := Tree.ok_node (by decide +kernel) t883_ok t885_ok
noncomputable def t881 : Tree := .node t879 5395584666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t884
theorem t881_ok : t881.ok = true := Tree.ok_node (by decide +kernel) t879_ok t884_ok
noncomputable def t876 : Tree := .node t871 5395088970 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t881
theorem t876_ok : t876.ok = true := Tree.ok_node (by decide +kernel) t871_ok t881_ok
noncomputable def t865 : Tree := .node t854 5390366234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) t876
theorem t865_ok : t865.ok = true := Tree.ok_node (by decide +kernel) t854_ok t876_ok
noncomputable def t887 : Tree := .node Tree.nil 5395995446 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t887_ok : t887.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t888 : Tree := .node t887 5396054682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t888_ok : t888.ok = true := Tree.ok_node (by decide +kernel) t887_ok rfl
noncomputable def t890 : Tree := .node Tree.nil 5396060826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t890_ok : t890.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t891 : Tree := .node t890 5396063898 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t891_ok : t891.ok = true := Tree.ok_node (by decide +kernel) t890_ok rfl
noncomputable def t889 : Tree := .node t888 5396056650 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t891
theorem t889_ok : t889.ok = true := Tree.ok_node (by decide +kernel) t888_ok t891_ok
noncomputable def t893 : Tree := .node Tree.nil 5396064618 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t893_ok : t893.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t894 : Tree := .node t893 5396064666 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t894_ok : t894.ok = true := Tree.ok_node (by decide +kernel) t893_ok rfl
noncomputable def t896 : Tree := .node Tree.nil 5398648346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t896_ok : t896.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t895 : Tree := .node t894 5396076186 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t896
theorem t895_ok : t895.ok = true := Tree.ok_node (by decide +kernel) t894_ok t896_ok
noncomputable def t892 : Tree := .node t889 5396064522 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t895
theorem t892_ok : t892.ok = true := Tree.ok_node (by decide +kernel) t889_ok t895_ok
noncomputable def t898 : Tree := .node Tree.nil 5398836762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t898_ok : t898.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t899 : Tree := .node t898 5399016986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t899_ok : t899.ok = true := Tree.ok_node (by decide +kernel) t898_ok rfl
noncomputable def t901 : Tree := .node Tree.nil 5399658650 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t901_ok : t901.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t900 : Tree := .node t899 5399646838 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t901
theorem t900_ok : t900.ok = true := Tree.ok_node (by decide +kernel) t899_ok t901_ok
noncomputable def t903 : Tree := .node Tree.nil 5399660186 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t903_ok : t903.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t904 : Tree := .node t903 5399660906 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t904_ok : t904.ok = true := Tree.ok_node (by decide +kernel) t903_ok rfl
noncomputable def t906 : Tree := .node Tree.nil 5399663018 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t906_ok : t906.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t905 : Tree := .node t904 5399660954 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t906
theorem t905_ok : t905.ok = true := Tree.ok_node (by decide +kernel) t904_ok t906_ok
noncomputable def t902 : Tree := .node t900 5399659418 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t905
theorem t902_ok : t902.ok = true := Tree.ok_node (by decide +kernel) t900_ok t905_ok
noncomputable def t897 : Tree := .node t892 5398704282 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 1))))) [] (.loop 30) t902
theorem t897_ok : t897.ok = true := Tree.ok_node (by decide +kernel) t892_ok t902_ok
noncomputable def t908 : Tree := .node Tree.nil 5399663258 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t908_ok : t908.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t909 : Tree := .node t908 5399667818 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t909_ok : t909.ok = true := Tree.ok_node (by decide +kernel) t908_ok rfl
noncomputable def t911 : Tree := .node Tree.nil 5399714330 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t911_ok : t911.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t912 : Tree := .node t911 5406747162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t912_ok : t912.ok = true := Tree.ok_node (by decide +kernel) t911_ok rfl
noncomputable def t910 : Tree := .node t909 5399667866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t912
theorem t910_ok : t910.ok = true := Tree.ok_node (by decide +kernel) t909_ok t912_ok
noncomputable def t914 : Tree := .node Tree.nil 5406885018 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t914_ok : t914.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t915 : Tree := .node t914 5407054362 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t915_ok : t915.ok = true := Tree.ok_node (by decide +kernel) t914_ok rfl
noncomputable def t917 : Tree := .node Tree.nil 5436054042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t917_ok : t917.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t916 : Tree := .node t915 5435857434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 0))))))))) [] (.loop 30) t917
theorem t916_ok : t916.ok = true := Tree.ok_node (by decide +kernel) t915_ok t917_ok
noncomputable def t913 : Tree := .node t910 5406759450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t916
theorem t913_ok : t913.ok = true := Tree.ok_node (by decide +kernel) t910_ok t916_ok
noncomputable def t919 : Tree := .node Tree.nil 5436324378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t919_ok : t919.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t920 : Tree := .node t919 5436434970 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t920_ok : t920.ok = true := Tree.ok_node (by decide +kernel) t919_ok rfl
noncomputable def t922 : Tree := .node Tree.nil 5436448886 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0, 0] (.loop 30) Tree.nil
theorem t922_ok : t922.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t921 : Tree := .node t920 5436447258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) t922
theorem t921_ok : t921.ok = true := Tree.ok_node (by decide +kernel) t920_ok t922_ok
noncomputable def t924 : Tree := .node Tree.nil 5436449178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0] (.spine 1 30) Tree.nil
theorem t924_ok : t924.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t925 : Tree := .node t924 5437037082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t925_ok : t925.ok = true := Tree.ok_node (by decide +kernel) t924_ok rfl
noncomputable def t927 : Tree := .node Tree.nil 5437512218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t927_ok : t927.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t926 : Tree := .node t925 5437352474 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))))) [0, 0, 0] (.rcyc [0, 0, 1] []) t927
theorem t926_ok : t926.ok = true := Tree.ok_node (by decide +kernel) t925_ok t927_ok
noncomputable def t923 : Tree := .node t921 5436449130 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0, 0] (.spine 2 30) t926
theorem t923_ok : t923.ok = true := Tree.ok_node (by decide +kernel) t921_ok t926_ok
noncomputable def t918 : Tree := .node t913 5436250650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t923
theorem t918_ok : t918.ok = true := Tree.ok_node (by decide +kernel) t913_ok t923_ok
noncomputable def t907 : Tree := .node t897 5399663210 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t918
theorem t907_ok : t907.ok = true := Tree.ok_node (by decide +kernel) t897_ok t918_ok
noncomputable def t886 : Tree := .node t865 5395809434 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t907
theorem t886_ok : t886.ok = true := Tree.ok_node (by decide +kernel) t865_ok t907_ok
noncomputable def t929 : Tree := .node Tree.nil 5437757978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t929_ok : t929.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t930 : Tree := .node t929 5437759606 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t930_ok : t930.ok = true := Tree.ok_node (by decide +kernel) t929_ok rfl
noncomputable def t932 : Tree := .node Tree.nil 5437759898 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t932_ok : t932.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t933 : Tree := .node t932 5437823514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t933_ok : t933.ok = true := Tree.ok_node (by decide +kernel) t932_ok rfl
noncomputable def t931 : Tree := .node t930 5437759850 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t933
theorem t931_ok : t931.ok = true := Tree.ok_node (by decide +kernel) t930_ok t933_ok
noncomputable def t935 : Tree := .node Tree.nil 5438216730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t935_ok : t935.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t936 : Tree := .node t935 5438342298 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t936_ok : t936.ok = true := Tree.ok_node (by decide +kernel) t935_ok rfl
noncomputable def t938 : Tree := .node Tree.nil 5439580698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t938_ok : t938.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t937 : Tree := .node t936 5438511642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.var 0)))))) [] (.loop 30) t938
theorem t937_ok : t937.ok = true := Tree.ok_node (by decide +kernel) t936_ok t938_ok
noncomputable def t934 : Tree := .node t931 5438204442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))))) [] (.loop 30) t937
theorem t934_ok : t934.ok = true := Tree.ok_node (by decide +kernel) t931_ok t937_ok
noncomputable def t940 : Tree := .node Tree.nil 5439594614 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0, 0] (.loop 30) Tree.nil
theorem t940_ok : t940.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t941 : Tree := .node t940 5439594858 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t941_ok : t941.ok = true := Tree.ok_node (by decide +kernel) t940_ok rfl
noncomputable def t943 : Tree := .node Tree.nil 5440170522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t943_ok : t943.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t942 : Tree := .node t941 5439594906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0] (.spine 1 30) t943
theorem t942_ok : t942.ok = true := Tree.ok_node (by decide +kernel) t941_ok t943_ok
noncomputable def t945 : Tree := .node Tree.nil 5440461338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 0)))))))) [] (.sloop 1 16) Tree.nil
theorem t945_ok : t945.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t946 : Tree := .node t945 5440465434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 0)))))))) [] (.sloop 1 16) Tree.nil
theorem t946_ok : t946.ok = true := Tree.ok_node (by decide +kernel) t945_ok rfl
noncomputable def t948 : Tree := .node Tree.nil 5440498202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t948_ok : t948.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t947 : Tree := .node t946 5440494106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) t948
theorem t947_ok : t947.ok = true := Tree.ok_node (by decide +kernel) t946_ok t948_ok
noncomputable def t944 : Tree := .node t942 5440182810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 0)))))))) [] (.loop 30) t947
theorem t944_ok : t944.ok = true := Tree.ok_node (by decide +kernel) t942_ok t947_ok
noncomputable def t939 : Tree := .node t934 5439592986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) t944
theorem t939_ok : t939.ok = true := Tree.ok_node (by decide +kernel) t934_ok t944_ok
noncomputable def t950 : Tree := .node Tree.nil 5440657946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t950_ok : t950.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t951 : Tree := .node t950 5440854554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 1))))))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.lam (.var 1)))))] [] 0) Tree.nil
theorem t951_ok : t951.ok = true := Tree.ok_node (by decide +kernel) t950_ok rfl
noncomputable def t953 : Tree := .node Tree.nil 5440903706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t953_ok : t953.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t954 : Tree := .node t953 5440956954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t954_ok : t954.ok = true := Tree.ok_node (by decide +kernel) t953_ok rfl
noncomputable def t952 : Tree := .node t951 5440858650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 1))))))) [] (.loop 30) t954
theorem t952_ok : t952.ok = true := Tree.ok_node (by decide +kernel) t951_ok t954_ok
noncomputable def t956 : Tree := .node Tree.nil 5441280538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 1)))))))) [] (.sloop 1 16) Tree.nil
theorem t956_ok : t956.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t957 : Tree := .node t956 5441284634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.lam (.var 1)))))))) [] (.sloop 1 16) Tree.nil
theorem t957_ok : t957.ok = true := Tree.ok_node (by decide +kernel) t956_ok rfl
noncomputable def t959 : Tree := .node Tree.nil 5441497626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t959_ok : t959.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t958 : Tree := .node t957 5441301018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 2)))))))) [] (.sloop 1 16) t959
theorem t958_ok : t958.ok = true := Tree.ok_node (by decide +kernel) t957_ok t959_ok
noncomputable def t955 : Tree := .node t952 5440969242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 2))))))) [] (.loop 30) t958
theorem t955_ok : t955.ok = true := Tree.ok_node (by decide +kernel) t952_ok t958_ok
noncomputable def t961 : Tree := .node Tree.nil 5441743386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t961_ok : t961.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t962 : Tree := .node t961 5441755674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t962_ok : t962.ok = true := Tree.ok_node (by decide +kernel) t961_ok rfl
noncomputable def t964 : Tree := .node Tree.nil 5441757546 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0] (.spine 1 30) Tree.nil
theorem t964_ok : t964.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t963 : Tree := .node t962 5441757302 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0] (.loop 30) t964
theorem t963_ok : t963.ok = true := Tree.ok_node (by decide +kernel) t962_ok t964_ok
noncomputable def t966 : Tree := .node Tree.nil 5442427418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t966_ok : t966.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t967 : Tree := .node t966 5442431514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t967_ok : t967.ok = true := Tree.ok_node (by decide +kernel) t966_ok rfl
noncomputable def t969 : Tree := .node Tree.nil 5442529818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t969_ok : t969.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t968 : Tree := .node t967 5442480666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))))) [] (.loop 30) t969
theorem t968_ok : t968.ok = true := Tree.ok_node (by decide +kernel) t967_ok t969_ok
noncomputable def t965 : Tree := .node t963 5441757594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0] (.spine 1 30) t968
theorem t965_ok : t965.ok = true := Tree.ok_node (by decide +kernel) t963_ok t968_ok
noncomputable def t960 : Tree := .node t955 5441694234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))))) [] (.loop 30) t965
theorem t960_ok : t960.ok = true := Tree.ok_node (by decide +kernel) t955_ok t965_ok
noncomputable def t949 : Tree := .node t939 5440514586 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 2)))))))) [] (.loop 30) t960
theorem t949_ok : t949.ok = true := Tree.ok_node (by decide +kernel) t939_ok t960_ok
noncomputable def t971 : Tree := .node Tree.nil 5442543734 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t971_ok : t971.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t972 : Tree := .node t971 5442543978 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t972_ok : t972.ok = true := Tree.ok_node (by decide +kernel) t971_ok rfl
noncomputable def t974 : Tree := .node Tree.nil 5442701850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t974_ok : t974.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t975 : Tree := .node t974 5442726426 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t975_ok : t975.ok = true := Tree.ok_node (by decide +kernel) t974_ok rfl
noncomputable def t973 : Tree := .node t972 5442544026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0] (.spine 1 30) t975
theorem t973_ok : t973.ok = true := Tree.ok_node (by decide +kernel) t972_ok t975_ok
noncomputable def t977 : Tree := .node Tree.nil 5442740342 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t977_ok : t977.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t978 : Tree := .node t977 5442740586 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t978_ok : t978.ok = true := Tree.ok_node (by decide +kernel) t977_ok rfl
noncomputable def t980 : Tree := .node Tree.nil 5442765294 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t980_ok : t980.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t979 : Tree := .node t978 5442740634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t980
theorem t979_ok : t979.ok = true := Tree.ok_node (by decide +kernel) t978_ok t980_ok
noncomputable def t976 : Tree := .node t973 5442738714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t979
theorem t976_ok : t976.ok = true := Tree.ok_node (by decide +kernel) t973_ok t979_ok
noncomputable def t982 : Tree := .node Tree.nil 5442766454 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t982_ok : t982.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t983 : Tree := .node t982 5442769050 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t983_ok : t983.ok = true := Tree.ok_node (by decide +kernel) t982_ok rfl
noncomputable def t985 : Tree := .node Tree.nil 5442770346 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t985_ok : t985.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t984 : Tree := .node t983 5442769370 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t985
theorem t984_ok : t984.ok = true := Tree.ok_node (by decide +kernel) t983_ok t985_ok
noncomputable def t987 : Tree := .node Tree.nil 5442770586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t987_ok : t987.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t988 : Tree := .node t987 5442771306 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t988_ok : t988.ok = true := Tree.ok_node (by decide +kernel) t987_ok rfl
noncomputable def t990 : Tree := .node Tree.nil 5442935322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t990_ok : t990.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t989 : Tree := .node t988 5442771354 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t990
theorem t989_ok : t989.ok = true := Tree.ok_node (by decide +kernel) t988_ok t990_ok
noncomputable def t986 : Tree := .node t984 5442770538 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t989
theorem t986_ok : t986.ok = true := Tree.ok_node (by decide +kernel) t984_ok t989_ok
noncomputable def t981 : Tree := .node t976 5442766298 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [0, 0, 1] (.loop 30) t986
theorem t981_ok : t981.ok = true := Tree.ok_node (by decide +kernel) t976_ok t986_ok
noncomputable def t992 : Tree := .node Tree.nil 5442963674 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t992_ok : t992.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t993 : Tree := .node t992 5442963690 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t993_ok : t993.ok = true := Tree.ok_node (by decide +kernel) t992_ok rfl
noncomputable def t995 : Tree := .node Tree.nil 5442964074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t995_ok : t995.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t996 : Tree := .node t995 5442964634 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t996_ok : t996.ok = true := Tree.ok_node (by decide +kernel) t995_ok rfl
noncomputable def t994 : Tree := .node t993 5442963866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t996
theorem t994_ok : t994.ok = true := Tree.ok_node (by decide +kernel) t993_ok t996_ok
noncomputable def t998 : Tree := .node Tree.nil 5443459610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t998_ok : t998.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t999 : Tree := .node t998 5443473562 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.reg [(1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.ref 1))), (2, (.lam (.ref 1))), (0, (.app (.ref 1) (.ref 2))), (3, (.lam (.app (.var 0) (.ref 2)))), (0, (.app (.app (.ref 2) (.ref 2)) (.ref 3))), (0, (.app (.ref 1) (.ref 3))), (3, (.lam (.app (.var 0) (.ref 3)))), (0, (.app (.app (.ref 3) (.ref 3)) (.ref 3))), (0, (.app (.app (.ref 3) (.ref 2)) (.ref 3))), (0, (.app (.app (.ref 2) (.ref 3)) (.ref 3)))] [] 0) Tree.nil
theorem t999_ok : t999.ok = true := Tree.ok_node (by decide +kernel) t998_ok rfl
noncomputable def t1001 : Tree := .node Tree.nil 5443487978 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1001_ok : t1001.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1000 : Tree := .node t999 5443487962 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1001
theorem t1000_ok : t1000.ok = true := Tree.ok_node (by decide +kernel) t999_ok t1001_ok
noncomputable def t997 : Tree := .node t994 5443316250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 1)))))) [] (.loop 30) t1000
theorem t997_ok : t997.ok = true := Tree.ok_node (by decide +kernel) t994_ok t1000_ok
noncomputable def t1003 : Tree := .node Tree.nil 5443488362 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1003_ok : t1003.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1004 : Tree := .node t1003 5443488922 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1004_ok : t1004.ok = true := Tree.ok_node (by decide +kernel) t1003_ok rfl
noncomputable def t1006 : Tree := .node Tree.nil 5443585178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1006_ok : t1006.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1005 : Tree := .node t1004 5443557914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t1006
theorem t1005_ok : t1005.ok = true := Tree.ok_node (by decide +kernel) t1004_ok t1006_ok
noncomputable def t1008 : Tree := .node Tree.nil 5445376538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1008_ok : t1008.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1009 : Tree := .node t1008 5445626394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1009_ok : t1009.ok = true := Tree.ok_node (by decide +kernel) t1008_ok rfl
noncomputable def t1011 : Tree := .node Tree.nil 5445687834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1011_ok : t1011.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1010 : Tree := .node t1009 5445675546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 0))))) [] (.loop 30) t1011
theorem t1010_ok : t1010.ok = true := Tree.ok_node (by decide +kernel) t1009_ok t1011_ok
noncomputable def t1007 : Tree := .node t1005 5445294618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 0))))) [] (.loop 30) t1010
theorem t1007_ok : t1007.ok = true := Tree.ok_node (by decide +kernel) t1005_ok t1010_ok
noncomputable def t1002 : Tree := .node t997 5443488154 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1007
theorem t1002_ok : t1002.ok = true := Tree.ok_node (by decide +kernel) t997_ok t1007_ok
noncomputable def t991 : Tree := .node t981 5442949274 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) t1002
theorem t991_ok : t991.ok = true := Tree.ok_node (by decide +kernel) t981_ok t1002_ok
noncomputable def t970 : Tree := .node t949 5442542106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t991
theorem t970_ok : t970.ok = true := Tree.ok_node (by decide +kernel) t949_ok t991_ok
noncomputable def t928 : Tree := .node t886 5437626906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 0))))))) [] (.loop 30) t970
theorem t928_ok : t928.ok = true := Tree.ok_node (by decide +kernel) t886_ok t970_ok
noncomputable def t843 : Tree := .node t759 5376448154 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t928
theorem t843_ok : t843.ok = true := Tree.ok_node (by decide +kernel) t759_ok t928_ok
noncomputable def t1013 : Tree := .node Tree.nil 5445689706 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1013_ok : t1013.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1014 : Tree := .node t1013 5445689754 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1014_ok : t1014.ok = true := Tree.ok_node (by decide +kernel) t1013_ok rfl
noncomputable def t1016 : Tree := .node Tree.nil 5445884442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1016_ok : t1016.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1017 : Tree := .node t1016 5445886070 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t1017_ok : t1017.ok = true := Tree.ok_node (by decide +kernel) t1016_ok rfl
noncomputable def t1015 : Tree := .node t1014 5445872154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t1017
theorem t1015_ok : t1015.ok = true := Tree.ok_node (by decide +kernel) t1014_ok t1017_ok
noncomputable def t1019 : Tree := .node Tree.nil 5445886362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1019_ok : t1019.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1020 : Tree := .node t1019 5445911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 0] (.loop 30) Tree.nil
theorem t1020_ok : t1020.ok = true := Tree.ok_node (by decide +kernel) t1019_ok rfl
noncomputable def t1022 : Tree := .node Tree.nil 5445912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t1022_ok : t1022.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1021 : Tree := .node t1020 5445912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 1] (.loop 30) t1022
theorem t1021_ok : t1021.ok = true := Tree.ok_node (by decide +kernel) t1020_ok t1022_ok
noncomputable def t1018 : Tree := .node t1015 5445886314 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) t1021
theorem t1018_ok : t1018.ok = true := Tree.ok_node (by decide +kernel) t1015_ok t1021_ok
noncomputable def t1024 : Tree := .node Tree.nil 5445915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1024_ok : t1024.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1025 : Tree := .node t1024 5445916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t1025_ok : t1025.ok = true := Tree.ok_node (by decide +kernel) t1024_ok rfl
noncomputable def t1027 : Tree := .node Tree.nil 5445916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1027_ok : t1027.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1028 : Tree := .node t1027 5445917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) Tree.nil
theorem t1028_ok : t1028.ok = true := Tree.ok_node (by decide +kernel) t1027_ok rfl
noncomputable def t1026 : Tree := .node t1025 5445916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) t1028
theorem t1026_ok : t1026.ok = true := Tree.ok_node (by decide +kernel) t1025_ok t1028_ok
noncomputable def t1030 : Tree := .node Tree.nil 5448981018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1030_ok : t1030.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1031 : Tree := .node t1030 5448985114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 1))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1031_ok : t1031.ok = true := Tree.ok_node (by decide +kernel) t1030_ok rfl
noncomputable def t1033 : Tree := .node Tree.nil 5449083418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1)))))] [(1, 4)] 0) Tree.nil
theorem t1033_ok : t1033.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1032 : Tree := .node t1031 5449030170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 1))))) [] (.loop 30) t1033
theorem t1032_ok : t1032.ok = true := Tree.ok_node (by decide +kernel) t1031_ok t1033_ok
noncomputable def t1029 : Tree := .node t1026 5445917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 2 30) t1032
theorem t1029_ok : t1029.ok = true := Tree.ok_node (by decide +kernel) t1026_ok t1032_ok
noncomputable def t1023 : Tree := .node t1018 5445914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t1029
theorem t1023_ok : t1023.ok = true := Tree.ok_node (by decide +kernel) t1018_ok t1029_ok
noncomputable def t1035 : Tree := .node Tree.nil 5449240730 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1035_ok : t1035.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1036 : Tree := .node t1035 5449255130 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1036_ok : t1036.ok = true := Tree.ok_node (by decide +kernel) t1035_ok rfl
noncomputable def t1038 : Tree := .node Tree.nil 5449255322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1038_ok : t1038.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1039 : Tree := .node t1038 5449255530 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1039_ok : t1039.ok = true := Tree.ok_node (by decide +kernel) t1038_ok rfl
noncomputable def t1037 : Tree := .node t1036 5449255146 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 1 30) t1039
theorem t1037_ok : t1037.ok = true := Tree.ok_node (by decide +kernel) t1036_ok t1039_ok
noncomputable def t1041 : Tree := .node Tree.nil 5449485146 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.sloop 1 16) Tree.nil
theorem t1041_ok : t1041.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1042 : Tree := .node t1041 5449485530 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1042_ok : t1042.ok = true := Tree.ok_node (by decide +kernel) t1041_ok rfl
noncomputable def t1044 : Tree := .node Tree.nil 5452753434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1044_ok : t1044.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1043 : Tree := .node t1042 5449485546 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) t1044
theorem t1043_ok : t1043.ok = true := Tree.ok_node (by decide +kernel) t1042_ok t1044_ok
noncomputable def t1040 : Tree := .node t1037 5449256090 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t1043
theorem t1040_ok : t1040.ok = true := Tree.ok_node (by decide +kernel) t1037_ok t1043_ok
noncomputable def t1046 : Tree := .node Tree.nil 5453048346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0)))))))) [] (.sloop 1 16) Tree.nil
theorem t1046_ok : t1046.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1047 : Tree := .node t1046 5453081114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1047_ok : t1047.ok = true := Tree.ok_node (by decide +kernel) t1046_ok rfl
noncomputable def t1049 : Tree := .node Tree.nil 5453539866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1049_ok : t1049.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1048 : Tree := .node t1047 5453097498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2)))))))) [] (.loop 30) t1049
theorem t1048_ok : t1048.ok = true := Tree.ok_node (by decide +kernel) t1047_ok t1049_ok
noncomputable def t1051 : Tree := .node Tree.nil 5453883930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2)))))))) [] (.sloop 2 16) Tree.nil
theorem t1051_ok : t1051.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1052 : Tree := .node t1051 5454080538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t1052_ok : t1052.ok = true := Tree.ok_node (by decide +kernel) t1051_ok rfl
noncomputable def t1054 : Tree := .node Tree.nil 5454326298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1054_ok : t1054.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1053 : Tree := .node t1052 5454277146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 3 30) t1054
theorem t1053_ok : t1053.ok = true := Tree.ok_node (by decide +kernel) t1052_ok t1054_ok
noncomputable def t1050 : Tree := .node t1048 5453552154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 2))))))) [] (.loop 30) t1053
theorem t1050_ok : t1050.ok = true := Tree.ok_node (by decide +kernel) t1048_ok t1053_ok
noncomputable def t1045 : Tree := .node t1040 5452765722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) t1050
theorem t1045_ok : t1045.ok = true := Tree.ok_node (by decide +kernel) t1040_ok t1050_ok
noncomputable def t1034 : Tree := .node t1023 5449226778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) t1045
theorem t1034_ok : t1034.ok = true := Tree.ok_node (by decide +kernel) t1023_ok t1045_ok
noncomputable def t1056 : Tree := .node Tree.nil 5454340214 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1056_ok : t1056.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1057 : Tree := .node t1056 5454340458 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1057_ok : t1057.ok = true := Tree.ok_node (by decide +kernel) t1056_ok rfl
noncomputable def t1059 : Tree := .node Tree.nil 5455063578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1059_ok : t1059.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1060 : Tree := .node t1059 5455112730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1060_ok : t1060.ok = true := Tree.ok_node (by decide +kernel) t1059_ok rfl
noncomputable def t1058 : Tree := .node t1057 5454340506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1060
theorem t1058_ok : t1058.ok = true := Tree.ok_node (by decide +kernel) t1057_ok t1060_ok
noncomputable def t1062 : Tree := .node Tree.nil 5455126646 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t1062_ok : t1062.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1063 : Tree := .node t1062 5455126890 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1063_ok : t1063.ok = true := Tree.ok_node (by decide +kernel) t1062_ok rfl
noncomputable def t1065 : Tree := .node Tree.nil 5455309338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1065_ok : t1065.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1064 : Tree := .node t1063 5455126938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0] (.spine 1 30) t1065
theorem t1064_ok : t1064.ok = true := Tree.ok_node (by decide +kernel) t1063_ok t1065_ok
noncomputable def t1061 : Tree := .node t1058 5455125018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) t1064
theorem t1061_ok : t1061.ok = true := Tree.ok_node (by decide +kernel) t1058_ok t1064_ok
noncomputable def t1067 : Tree := .node Tree.nil 5455323254 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t1067_ok : t1067.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1068 : Tree := .node t1067 5455323498 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1068_ok : t1068.ok = true := Tree.ok_node (by decide +kernel) t1067_ok rfl
noncomputable def t1070 : Tree := .node Tree.nil 5455899162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t1070_ok : t1070.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1069 : Tree := .node t1068 5455323546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0] (.spine 1 30) t1070
theorem t1069_ok : t1069.ok = true := Tree.ok_node (by decide +kernel) t1068_ok t1070_ok
noncomputable def t1072 : Tree := .node Tree.nil 5456056474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1072_ok : t1072.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1073 : Tree := .node t1072 5456070874 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t1073_ok : t1073.ok = true := Tree.ok_node (by decide +kernel) t1072_ok rfl
noncomputable def t1075 : Tree := .node Tree.nil 5456071066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t1075_ok : t1075.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1074 : Tree := .node t1073 5456070890 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t1075
theorem t1074_ok : t1074.ok = true := Tree.ok_node (by decide +kernel) t1073_ok t1075_ok
noncomputable def t1071 : Tree := .node t1069 5456042522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1)))))] [] 0) t1074
theorem t1071_ok : t1071.ok = true := Tree.ok_node (by decide +kernel) t1069_ok t1074_ok
noncomputable def t1066 : Tree := .node t1061 5455321626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t1071
theorem t1066_ok : t1066.ok = true := Tree.ok_node (by decide +kernel) t1061_ok t1071_ok
noncomputable def t1077 : Tree := .node Tree.nil 5456071834 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t1077_ok : t1077.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1078 : Tree := .node t1077 5457029658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2)))))))) [] (.sloop 1 16) Tree.nil
theorem t1078_ok : t1078.ok = true := Tree.ok_node (by decide +kernel) t1077_ok rfl
noncomputable def t1080 : Tree := .node Tree.nil 5457422874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1080_ok : t1080.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1081 : Tree := .node t1080 5457472026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1081_ok : t1081.ok = true := Tree.ok_node (by decide +kernel) t1080_ok rfl
noncomputable def t1079 : Tree := .node t1078 5457226266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t1081
theorem t1079_ok : t1079.ok = true := Tree.ok_node (by decide +kernel) t1078_ok t1081_ok
noncomputable def t1083 : Tree := .node Tree.nil 5459192346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1083_ok : t1083.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1084 : Tree := .node t1083 5459487258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1084_ok : t1084.ok = true := Tree.ok_node (by decide +kernel) t1083_ok rfl
noncomputable def t1086 : Tree := .node Tree.nil 5459560986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1086_ok : t1086.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1085 : Tree := .node t1084 5459548698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1086
theorem t1085_ok : t1085.ok = true := Tree.ok_node (by decide +kernel) t1084_ok t1086_ok
noncomputable def t1082 : Tree := .node t1079 5457484314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) t1085
theorem t1082_ok : t1082.ok = true := Tree.ok_node (by decide +kernel) t1079_ok t1085_ok
noncomputable def t1088 : Tree := .node Tree.nil 5462092314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1088_ok : t1088.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1089 : Tree := .node t1088 5462141466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1089_ok : t1089.ok = true := Tree.ok_node (by decide +kernel) t1088_ok rfl
noncomputable def t1091 : Tree := .node Tree.nil 5462202906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1091_ok : t1091.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1090 : Tree := .node t1089 5462190618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t1091
theorem t1090_ok : t1090.ok = true := Tree.ok_node (by decide +kernel) t1089_ok t1091_ok
noncomputable def t1093 : Tree := .node Tree.nil 5462204778 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1093_ok : t1093.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1094 : Tree := .node t1093 5462204826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1094_ok : t1094.ok = true := Tree.ok_node (by decide +kernel) t1093_ok rfl
noncomputable def t1096 : Tree := .node Tree.nil 5462632986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1096_ok : t1096.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1095 : Tree := .node t1094 5462338074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0))))) [] (.sloop 1 16) t1096
theorem t1095_ok : t1095.ok = true := Tree.ok_node (by decide +kernel) t1094_ok t1096_ok
noncomputable def t1092 : Tree := .node t1090 5462204534 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) t1095
theorem t1092_ok : t1092.ok = true := Tree.ok_node (by decide +kernel) t1090_ok t1095_ok
noncomputable def t1087 : Tree := .node t1082 5459575962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t1092
theorem t1087_ok : t1087.ok = true := Tree.ok_node (by decide +kernel) t1082_ok t1092_ok
noncomputable def t1076 : Tree := .node t1066 5456071274 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t1087
theorem t1076_ok : t1076.ok = true := Tree.ok_node (by decide +kernel) t1066_ok t1087_ok
noncomputable def t1055 : Tree := .node t1034 5454338586 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1076
theorem t1055_ok : t1055.ok = true := Tree.ok_node (by decide +kernel) t1034_ok t1076_ok
noncomputable def t1098 : Tree := .node Tree.nil 5462706714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1098_ok : t1098.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1099 : Tree := .node t1098 5462721690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1099_ok : t1099.ok = true := Tree.ok_node (by decide +kernel) t1098_ok rfl
noncomputable def t1101 : Tree := .node Tree.nil 5463173658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1101_ok : t1101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1102 : Tree := .node t1101 5463185946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1102_ok : t1102.ok = true := Tree.ok_node (by decide +kernel) t1101_ok rfl
noncomputable def t1100 : Tree := .node t1099 5463111194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1102
theorem t1100_ok : t1100.ok = true := Tree.ok_node (by decide +kernel) t1099_ok t1102_ok
noncomputable def t1104 : Tree := .node Tree.nil 5463357978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1104_ok : t1104.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1105 : Tree := .node t1104 5463370266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1105_ok : t1105.ok = true := Tree.ok_node (by decide +kernel) t1104_ok rfl
noncomputable def t1107 : Tree := .node Tree.nil 5463384182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1107_ok : t1107.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1106 : Tree := .node t1105 5463382554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1107
theorem t1106_ok : t1106.ok = true := Tree.ok_node (by decide +kernel) t1105_ok t1107_ok
noncomputable def t1103 : Tree := .node t1100 5463345690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 0))))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1106
theorem t1103_ok : t1103.ok = true := Tree.ok_node (by decide +kernel) t1100_ok t1106_ok
noncomputable def t1109 : Tree := .node Tree.nil 5463384474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1109_ok : t1109.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1110 : Tree := .node t1109 5463396506 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1110_ok : t1110.ok = true := Tree.ok_node (by decide +kernel) t1109_ok rfl
noncomputable def t1112 : Tree := .node Tree.nil 5463493146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1112_ok : t1112.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1111 : Tree := .node t1110 5463419418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1112
theorem t1111_ok : t1111.ok = true := Tree.ok_node (by decide +kernel) t1110_ok t1112_ok
noncomputable def t1114 : Tree := .node Tree.nil 5463609974 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t1114_ok : t1114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1115 : Tree := .node t1114 5463621786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1115_ok : t1115.ok = true := Tree.ok_node (by decide +kernel) t1114_ok rfl
noncomputable def t1117 : Tree := .node Tree.nil 5463623322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1117_ok : t1117.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1116 : Tree := .node t1115 5463622554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t1117
theorem t1116_ok : t1116.ok = true := Tree.ok_node (by decide +kernel) t1115_ok t1117_ok
noncomputable def t1113 : Tree := .node t1111 5463508122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t1116
theorem t1113_ok : t1113.ok = true := Tree.ok_node (by decide +kernel) t1111_ok t1116_ok
noncomputable def t1108 : Tree := .node t1103 5463384426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1113
theorem t1108_ok : t1108.ok = true := Tree.ok_node (by decide +kernel) t1103_ok t1113_ok
noncomputable def t1119 : Tree := .node Tree.nil 5463624090 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t1119_ok : t1119.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1120 : Tree := .node t1119 5463626154 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1120_ok : t1120.ok = true := Tree.ok_node (by decide +kernel) t1119_ok rfl
noncomputable def t1122 : Tree := .node Tree.nil 5463626394 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1122_ok : t1122.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1123 : Tree := .node t1122 5463628074 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1123_ok : t1123.ok = true := Tree.ok_node (by decide +kernel) t1122_ok rfl
noncomputable def t1121 : Tree := .node t1120 5463626346 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) t1123
theorem t1121_ok : t1121.ok = true := Tree.ok_node (by decide +kernel) t1120_ok t1123_ok
noncomputable def t1125 : Tree := .node Tree.nil 5463630954 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1125_ok : t1125.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1126 : Tree := .node t1125 5463631002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t1126_ok : t1126.ok = true := Tree.ok_node (by decide +kernel) t1125_ok rfl
noncomputable def t1128 : Tree := .node Tree.nil 5463677466 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1128_ok : t1128.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1127 : Tree := .node t1126 5463631434 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t1128
theorem t1127_ok : t1127.ok = true := Tree.ok_node (by decide +kernel) t1126_ok t1128_ok
noncomputable def t1124 : Tree := .node t1121 5463628362 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t1127
theorem t1124_ok : t1124.ok = true := Tree.ok_node (by decide +kernel) t1121_ok t1127_ok
noncomputable def t1130 : Tree := .node Tree.nil 5473606170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1130_ok : t1130.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1131 : Tree := .node t1130 5473620122 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 1))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1131_ok : t1131.ok = true := Tree.ok_node (by decide +kernel) t1130_ok rfl
noncomputable def t1133 : Tree := .node Tree.nil 5473688090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1133_ok : t1133.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1132 : Tree := .node t1131 5473679898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))) (.var 0)))) [] (.loop 30) t1133
theorem t1132_ok : t1132.ok = true := Tree.ok_node (by decide +kernel) t1131_ok t1133_ok
noncomputable def t1135 : Tree := .node Tree.nil 5473802778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1135_ok : t1135.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1136 : Tree := .node t1135 5473804406 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1136_ok : t1136.ok = true := Tree.ok_node (by decide +kernel) t1135_ok rfl
noncomputable def t1138 : Tree := .node Tree.nil 5473804698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1138_ok : t1138.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1137 : Tree := .node t1136 5473804650 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t1138
theorem t1137_ok : t1137.ok = true := Tree.ok_node (by decide +kernel) t1136_ok t1138_ok
noncomputable def t1134 : Tree := .node t1132 5473692186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))) (.var 0)))) [] (.loop 30) t1137
theorem t1134_ok : t1134.ok = true := Tree.ok_node (by decide +kernel) t1132_ok t1137_ok
noncomputable def t1129 : Tree := .node t1124 5473593882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))) (.var 0)))) [] (.loop 30) t1134
theorem t1129_ok : t1129.ok = true := Tree.ok_node (by decide +kernel) t1124_ok t1134_ok
noncomputable def t1118 : Tree := .node t1108 5463624042 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t1129
theorem t1118_ok : t1118.ok = true := Tree.ok_node (by decide +kernel) t1108_ok t1129_ok
noncomputable def t1140 : Tree := .node Tree.nil 5473937946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t1140_ok : t1140.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1141 : Tree := .node t1140 5473987098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t1141_ok : t1141.ok = true := Tree.ok_node (by decide +kernel) t1140_ok rfl
noncomputable def t1143 : Tree := .node Tree.nil 5474001014 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1143_ok : t1143.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1144 : Tree := .node t1143 5474001258 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1144_ok : t1144.ok = true := Tree.ok_node (by decide +kernel) t1143_ok rfl
noncomputable def t1142 : Tree := .node t1141 5473999386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t1144
theorem t1142_ok : t1142.ok = true := Tree.ok_node (by decide +kernel) t1141_ok t1144_ok
noncomputable def t1146 : Tree := .node Tree.nil 5474013338 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1146_ok : t1146.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1147 : Tree := .node t1146 5474046106 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1147_ok : t1147.ok = true := Tree.ok_node (by decide +kernel) t1146_ok rfl
noncomputable def t1149 : Tree := .node Tree.nil 5474195994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1149_ok : t1149.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1148 : Tree := .node t1147 5474183706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t1149
theorem t1148_ok : t1148.ok = true := Tree.ok_node (by decide +kernel) t1147_ok t1149_ok
noncomputable def t1145 : Tree := .node t1142 5474001306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t1148
theorem t1145_ok : t1145.ok = true := Tree.ok_node (by decide +kernel) t1142_ok t1148_ok
noncomputable def t1151 : Tree := .node Tree.nil 5474197866 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1151_ok : t1151.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1152 : Tree := .node t1151 5474197914 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1152_ok : t1152.ok = true := Tree.ok_node (by decide +kernel) t1151_ok rfl
noncomputable def t1154 : Tree := .node Tree.nil 5474392602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1154_ok : t1154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1153 : Tree := .node t1152 5474226650 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t1154
theorem t1153_ok : t1153.ok = true := Tree.ok_node (by decide +kernel) t1152_ok t1154_ok
noncomputable def t1156 : Tree := .node Tree.nil 5474419318 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1156_ok : t1156.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1157 : Tree := .node t1156 5474420954 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1157_ok : t1157.ok = true := Tree.ok_node (by decide +kernel) t1156_ok rfl
noncomputable def t1159 : Tree := .node Tree.nil 5474421146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1159_ok : t1159.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1158 : Tree := .node t1157 5474420970 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1159
theorem t1158_ok : t1158.ok = true := Tree.ok_node (by decide +kernel) t1157_ok t1159_ok
noncomputable def t1155 : Tree := .node t1153 5474406554 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1158
theorem t1155_ok : t1155.ok = true := Tree.ok_node (by decide +kernel) t1153_ok t1158_ok
noncomputable def t1150 : Tree := .node t1145 5474197622 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0, 0] (.loop 30) t1155
theorem t1150_ok : t1150.ok = true := Tree.ok_node (by decide +kernel) t1145_ok t1155_ok
noncomputable def t1161 : Tree := .node Tree.nil 5474421914 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1161_ok : t1161.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1162 : Tree := .node t1161 5474675226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))) (.var 0)))) [] (.sloop 1 16) Tree.nil
theorem t1162_ok : t1162.ok = true := Tree.ok_node (by decide +kernel) t1161_ok rfl
noncomputable def t1164 : Tree := .node Tree.nil 5474773530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1164_ok : t1164.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1165 : Tree := .node t1164 5474785818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1165_ok : t1165.ok = true := Tree.ok_node (by decide +kernel) t1164_ok rfl
noncomputable def t1163 : Tree := .node t1162 5474724378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) t1165
theorem t1163_ok : t1163.ok = true := Tree.ok_node (by decide +kernel) t1162_ok t1165_ok
noncomputable def t1167 : Tree := .node Tree.nil 5475215898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.var 0)))) [] (.sloop 2 16) Tree.nil
theorem t1167_ok : t1167.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1168 : Tree := .node t1167 5475289626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1168_ok : t1168.ok = true := Tree.ok_node (by decide +kernel) t1167_ok rfl
noncomputable def t1170 : Tree := .node Tree.nil 5475940890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1170_ok : t1170.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1169 : Tree := .node t1168 5475304602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) t1170
theorem t1169_ok : t1169.ok = true := Tree.ok_node (by decide +kernel) t1168_ok t1170_ok
noncomputable def t1166 : Tree := .node t1163 5474832538 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t1169
theorem t1166_ok : t1166.ok = true := Tree.ok_node (by decide +kernel) t1163_ok t1169_ok
noncomputable def t1172 : Tree := .node Tree.nil 5475965466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1172_ok : t1172.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1173 : Tree := .node t1172 5475967094 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1173_ok : t1173.ok = true := Tree.ok_node (by decide +kernel) t1172_ok rfl
noncomputable def t1175 : Tree := .node Tree.nil 5475967386 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1175_ok : t1175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1174 : Tree := .node t1173 5475967338 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) t1175
theorem t1174_ok : t1174.ok = true := Tree.ok_node (by decide +kernel) t1173_ok t1175_ok
noncomputable def t1177 : Tree := .node Tree.nil 5476002330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1177_ok : t1177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1178 : Tree := .node t1177 5476076058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1178_ok : t1178.ok = true := Tree.ok_node (by decide +kernel) t1177_ok rfl
noncomputable def t1180 : Tree := .node Tree.nil 5476091034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1180_ok : t1180.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1179 : Tree := .node t1178 5476090938 (.app (.lam (.app (.var 0) (.lam (.lam (.var 2))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t1180
theorem t1179_ok : t1179.ok = true := Tree.ok_node (by decide +kernel) t1178_ok t1180_ok
noncomputable def t1176 : Tree := .node t1174 5475979418 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [] (.loop 30) t1179
theorem t1176_ok : t1176.ok = true := Tree.ok_node (by decide +kernel) t1174_ok t1179_ok
noncomputable def t1171 : Tree := .node t1166 5475953178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) t1176
theorem t1171_ok : t1171.ok = true := Tree.ok_node (by decide +kernel) t1166_ok t1176_ok
noncomputable def t1160 : Tree := .node t1150 5474421354 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1171
theorem t1160_ok : t1160.ok = true := Tree.ok_node (by decide +kernel) t1150_ok t1171_ok
noncomputable def t1139 : Tree := .node t1118 5473888794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))) (.var 0)))) [] (.loop 30) t1160
theorem t1139_ok : t1139.ok = true := Tree.ok_node (by decide +kernel) t1118_ok t1160_ok
noncomputable def t1097 : Tree := .node t1055 5462694426 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1139
theorem t1097_ok : t1097.ok = true := Tree.ok_node (by decide +kernel) t1055_ok t1139_ok
noncomputable def t1182 : Tree := .node Tree.nil 5476204698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1182_ok : t1182.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1183 : Tree := .node t1182 5476204986 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1183_ok : t1183.ok = true := Tree.ok_node (by decide +kernel) t1182_ok rfl
noncomputable def t1185 : Tree := .node Tree.nil 5476205802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1185_ok : t1185.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1186 : Tree := .node t1185 5476206234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1186_ok : t1186.ok = true := Tree.ok_node (by decide +kernel) t1185_ok rfl
noncomputable def t1184 : Tree := .node t1183 5476205466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1186
theorem t1184_ok : t1184.ok = true := Tree.ok_node (by decide +kernel) t1183_ok t1186_ok
noncomputable def t1188 : Tree := .node Tree.nil 5476207002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1188_ok : t1188.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1189 : Tree := .node t1188 5476207770 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1189_ok : t1189.ok = true := Tree.ok_node (by decide +kernel) t1188_ok rfl
noncomputable def t1191 : Tree := .node Tree.nil 5476209066 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1191_ok : t1191.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1190 : Tree := .node t1189 5476208874 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1191
theorem t1190_ok : t1190.ok = true := Tree.ok_node (by decide +kernel) t1189_ok t1191_ok
noncomputable def t1187 : Tree := .node t1184 5476206954 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t1190
theorem t1187_ok : t1187.ok = true := Tree.ok_node (by decide +kernel) t1184_ok t1190_ok
noncomputable def t1193 : Tree := .node Tree.nil 5476209306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1193_ok : t1193.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1194 : Tree := .node t1193 5476210986 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1194_ok : t1194.ok = true := Tree.ok_node (by decide +kernel) t1193_ok rfl
noncomputable def t1196 : Tree := .node Tree.nil 5476213818 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1196_ok : t1196.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1195 : Tree := .node t1194 5476211274 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1196
theorem t1195_ok : t1195.ok = true := Tree.ok_node (by decide +kernel) t1194_ok t1196_ok
noncomputable def t1198 : Tree := .node Tree.nil 5476213914 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) Tree.nil
theorem t1198_ok : t1198.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1199 : Tree := .node t1198 5476214346 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1199_ok : t1199.ok = true := Tree.ok_node (by decide +kernel) t1198_ok rfl
noncomputable def t1201 : Tree := .node Tree.nil 5477785326 (.app (.lam (.lam (.lam (.app (.var 2) (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1201_ok : t1201.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1200 : Tree := .node t1199 5476260378 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1201
theorem t1200_ok : t1200.ok = true := Tree.ok_node (by decide +kernel) t1199_ok t1201_ok
noncomputable def t1197 : Tree := .node t1195 5476213866 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1200
theorem t1197_ok : t1197.ok = true := Tree.ok_node (by decide +kernel) t1195_ok t1200_ok
noncomputable def t1192 : Tree := .node t1187 5476209258 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t1197
theorem t1192_ok : t1192.ok = true := Tree.ok_node (by decide +kernel) t1187_ok t1197_ok
noncomputable def t1203 : Tree := .node Tree.nil 5477850550 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1203_ok : t1203.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1204 : Tree := .node t1203 5477856182 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1204_ok : t1204.ok = true := Tree.ok_node (by decide +kernel) t1203_ok rfl
noncomputable def t1206 : Tree := .node Tree.nil 5477878710 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1206_ok : t1206.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1207 : Tree := .node t1206 5477879414 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1207_ok : t1207.ok = true := Tree.ok_node (by decide +kernel) t1206_ok rfl
noncomputable def t1205 : Tree := .node t1204 5477856886 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1207
theorem t1205_ok : t1205.ok = true := Tree.ok_node (by decide +kernel) t1204_ok t1207_ok
noncomputable def t1209 : Tree := .node Tree.nil 5478024090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1209_ok : t1209.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1210 : Tree := .node t1209 5478024858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1210_ok : t1210.ok = true := Tree.ok_node (by decide +kernel) t1209_ok rfl
noncomputable def t1212 : Tree := .node Tree.nil 5478025626 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1212_ok : t1212.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1211 : Tree := .node t1210 5478025578 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1212
theorem t1211_ok : t1211.ok = true := Tree.ok_node (by decide +kernel) t1210_ok t1212_ok
noncomputable def t1208 : Tree := .node t1205 5478023322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 0)))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1211
theorem t1208_ok : t1208.ok = true := Tree.ok_node (by decide +kernel) t1205_ok t1211_ok
noncomputable def t1214 : Tree := .node Tree.nil 5478030234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1214_ok : t1214.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1215 : Tree := .node t1214 5478030746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1215_ok : t1215.ok = true := Tree.ok_node (by decide +kernel) t1214_ok rfl
noncomputable def t1217 : Tree := .node Tree.nil 5478032538 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1217_ok : t1217.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1216 : Tree := .node t1215 5478031002 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1217
theorem t1216_ok : t1216.ok = true := Tree.ok_node (by decide +kernel) t1215_ok t1217_ok
noncomputable def t1219 : Tree := .node Tree.nil 5478037914 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1219_ok : t1219.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1220 : Tree := .node t1219 5478040218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1220_ok : t1220.ok = true := Tree.ok_node (by decide +kernel) t1219_ok rfl
noncomputable def t1222 : Tree := .node Tree.nil 5478043034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1222_ok : t1222.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1221 : Tree := .node t1220 5478042074 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1222
theorem t1221_ok : t1221.ok = true := Tree.ok_node (by decide +kernel) t1220_ok t1222_ok
noncomputable def t1218 : Tree := .node t1216 5478037866 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1221
theorem t1218_ok : t1218.ok = true := Tree.ok_node (by decide +kernel) t1216_ok t1221_ok
noncomputable def t1213 : Tree := .node t1208 5478027930 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1218
theorem t1213_ok : t1213.ok = true := Tree.ok_node (by decide +kernel) t1208_ok t1218_ok
noncomputable def t1202 : Tree := .node t1192 5477792238 (.app (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1213
theorem t1202_ok : t1202.ok = true := Tree.ok_node (by decide +kernel) t1192_ok t1213_ok
noncomputable def t1224 : Tree := .node Tree.nil 5478046362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1224_ok : t1224.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1225 : Tree := .node t1224 5478049434 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1225_ok : t1225.ok = true := Tree.ok_node (by decide +kernel) t1224_ok rfl
noncomputable def t1227 : Tree := .node Tree.nil 5478050202 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1227_ok : t1227.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1228 : Tree := .node t1227 5478050970 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1228_ok : t1228.ok = true := Tree.ok_node (by decide +kernel) t1227_ok rfl
noncomputable def t1226 : Tree := .node t1225 5478050154 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1228
theorem t1226_ok : t1226.ok = true := Tree.ok_node (by decide +kernel) t1225_ok t1228_ok
noncomputable def t1230 : Tree := .node Tree.nil 5478053450 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1230_ok : t1230.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1231 : Tree := .node t1230 5478060186 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1231_ok : t1231.ok = true := Tree.ok_node (by decide +kernel) t1230_ok rfl
noncomputable def t1233 : Tree := .node Tree.nil 5478061482 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1233_ok : t1233.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1232 : Tree := .node t1231 5478060506 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1233
theorem t1232_ok : t1232.ok = true := Tree.ok_node (by decide +kernel) t1231_ok t1233_ok
noncomputable def t1229 : Tree := .node t1226 5478053018 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1232
theorem t1229_ok : t1229.ok = true := Tree.ok_node (by decide +kernel) t1226_ok t1232_ok
noncomputable def t1235 : Tree := .node Tree.nil 5478061722 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1235_ok : t1235.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1236 : Tree := .node t1235 5478062442 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1236_ok : t1236.ok = true := Tree.ok_node (by decide +kernel) t1235_ok rfl
noncomputable def t1238 : Tree := .node Tree.nil 5478074586 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1238_ok : t1238.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1237 : Tree := .node t1236 5478062490 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1238
theorem t1237_ok : t1237.ok = true := Tree.ok_node (by decide +kernel) t1236_ok t1238_ok
noncomputable def t1240 : Tree := .node Tree.nil 5478074778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1240_ok : t1240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1241 : Tree := .node t1240 5478074986 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1241_ok : t1241.ok = true := Tree.ok_node (by decide +kernel) t1240_ok rfl
noncomputable def t1243 : Tree := .node Tree.nil 5478089322 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1243_ok : t1243.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1242 : Tree := .node t1241 5478075546 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1243
theorem t1242_ok : t1242.ok = true := Tree.ok_node (by decide +kernel) t1241_ok t1243_ok
noncomputable def t1239 : Tree := .node t1237 5478074602 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1242
theorem t1239_ok : t1239.ok = true := Tree.ok_node (by decide +kernel) t1237_ok t1242_ok
noncomputable def t1234 : Tree := .node t1229 5478061674 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1239
theorem t1234_ok : t1234.ok = true := Tree.ok_node (by decide +kernel) t1229_ok t1239_ok
noncomputable def t1245 : Tree := .node Tree.nil 5478090474 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1245_ok : t1245.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1246 : Tree := .node t1245 5478090602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1246_ok : t1246.ok = true := Tree.ok_node (by decide +kernel) t1245_ok rfl
noncomputable def t1248 : Tree := .node Tree.nil 5478092394 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1248_ok : t1248.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1249 : Tree := .node t1248 5478092442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1249_ok : t1249.ok = true := Tree.ok_node (by decide +kernel) t1248_ok rfl
noncomputable def t1247 : Tree := .node t1246 5478090666 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1249
theorem t1247_ok : t1247.ok = true := Tree.ok_node (by decide +kernel) t1246_ok t1249_ok
noncomputable def t1251 : Tree := .node Tree.nil 5478094506 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t1251_ok : t1251.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1252 : Tree := .node t1251 5478095274 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t1252_ok : t1252.ok = true := Tree.ok_node (by decide +kernel) t1251_ok rfl
noncomputable def t1254 : Tree := .node Tree.nil 5478095514 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1254_ok : t1254.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1253 : Tree := .node t1252 5478095466 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1254
theorem t1253_ok : t1253.ok = true := Tree.ok_node (by decide +kernel) t1252_ok t1254_ok
noncomputable def t1250 : Tree := .node t1247 5478093738 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1253
theorem t1250_ok : t1250.ok = true := Tree.ok_node (by decide +kernel) t1247_ok t1253_ok
noncomputable def t1256 : Tree := .node Tree.nil 5478098538 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1256_ok : t1256.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1257 : Tree := .node t1256 5478098586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1257_ok : t1257.ok = true := Tree.ok_node (by decide +kernel) t1256_ok rfl
noncomputable def t1259 : Tree := .node Tree.nil 5478099354 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1259_ok : t1259.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1258 : Tree := .node t1257 5478099306 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1259
theorem t1258_ok : t1258.ok = true := Tree.ok_node (by decide +kernel) t1257_ok t1259_ok
noncomputable def t1261 : Tree := .node Tree.nil 5478102170 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1261_ok : t1261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1262 : Tree := .node t1261 5478106026 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1262_ok : t1262.ok = true := Tree.ok_node (by decide +kernel) t1261_ok rfl
noncomputable def t1264 : Tree := .node Tree.nil 5478107562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1264_ok : t1264.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1263 : Tree := .node t1262 5478106794 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1264
theorem t1263_ok : t1263.ok = true := Tree.ok_node (by decide +kernel) t1262_ok t1264_ok
noncomputable def t1260 : Tree := .node t1258 5478101610 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1263
theorem t1260_ok : t1260.ok = true := Tree.ok_node (by decide +kernel) t1258_ok t1263_ok
noncomputable def t1255 : Tree := .node t1250 5478098346 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1260
theorem t1255_ok : t1255.ok = true := Tree.ok_node (by decide +kernel) t1250_ok t1260_ok
noncomputable def t1244 : Tree := .node t1234 5478089370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1255
theorem t1244_ok : t1244.ok = true := Tree.ok_node (by decide +kernel) t1234_ok t1255_ok
noncomputable def t1223 : Tree := .node t1202 5478043290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1244
theorem t1223_ok : t1223.ok = true := Tree.ok_node (by decide +kernel) t1202_ok t1244_ok
noncomputable def t1266 : Tree := .node Tree.nil 5478107802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1266_ok : t1266.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1267 : Tree := .node t1266 5478114474 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1267_ok : t1267.ok = true := Tree.ok_node (by decide +kernel) t1266_ok rfl
noncomputable def t1269 : Tree := .node Tree.nil 5478115866 (.app (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1269_ok : t1269.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1270 : Tree := .node t1269 5478115914 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1270_ok : t1270.ok = true := Tree.ok_node (by decide +kernel) t1269_ok rfl
noncomputable def t1268 : Tree := .node t1267 5478115626 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1270
theorem t1268_ok : t1268.ok = true := Tree.ok_node (by decide +kernel) t1267_ok t1270_ok
noncomputable def t1272 : Tree := .node Tree.nil 5478125994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1272_ok : t1272.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1273 : Tree := .node t1272 5478126186 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1273_ok : t1273.ok = true := Tree.ok_node (by decide +kernel) t1272_ok rfl
noncomputable def t1275 : Tree := .node Tree.nil 5478126762 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1275_ok : t1275.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1274 : Tree := .node t1273 5478126234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1275
theorem t1274_ok : t1274.ok = true := Tree.ok_node (by decide +kernel) t1273_ok t1275_ok
noncomputable def t1271 : Tree := .node t1268 5478125802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1274
theorem t1271_ok : t1271.ok = true := Tree.ok_node (by decide +kernel) t1268_ok t1274_ok
noncomputable def t1277 : Tree := .node Tree.nil 5478128154 (.app (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1277_ok : t1277.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1278 : Tree := .node t1277 5478128202 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1278_ok : t1278.ok = true := Tree.ok_node (by decide +kernel) t1277_ok rfl
noncomputable def t1280 : Tree := .node Tree.nil 5478130026 (.app (.lam (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1280_ok : t1280.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1279 : Tree := .node t1278 5478129782 (.app (.lam (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1280
theorem t1279_ok : t1279.ok = true := Tree.ok_node (by decide +kernel) t1278_ok t1280_ok
noncomputable def t1282 : Tree := .node Tree.nil 5478130794 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1282_ok : t1282.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1283 : Tree := .node t1282 5478130842 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1283_ok : t1283.ok = true := Tree.ok_node (by decide +kernel) t1282_ok rfl
noncomputable def t1285 : Tree := .node Tree.nil 5478131274 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1285_ok : t1285.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1284 : Tree := .node t1283 5478130986 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1285
theorem t1284_ok : t1284.ok = true := Tree.ok_node (by decide +kernel) t1283_ok t1285_ok
noncomputable def t1281 : Tree := .node t1279 5478130074 (.app (.lam (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1284
theorem t1281_ok : t1281.ok = true := Tree.ok_node (by decide +kernel) t1279_ok t1284_ok
noncomputable def t1276 : Tree := .node t1271 5478127914 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1281
theorem t1276_ok : t1276.ok = true := Tree.ok_node (by decide +kernel) t1271_ok t1281_ok
noncomputable def t1287 : Tree := .node Tree.nil 5478171066 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1287_ok : t1287.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1288 : Tree := .node t1287 5478171098 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1288_ok : t1288.ok = true := Tree.ok_node (by decide +kernel) t1287_ok rfl
noncomputable def t1290 : Tree := .node Tree.nil 5478171546 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1290_ok : t1290.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1291 : Tree := .node t1290 5478171882 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1291_ok : t1291.ok = true := Tree.ok_node (by decide +kernel) t1290_ok rfl
noncomputable def t1289 : Tree := .node t1288 5478171114 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1291
theorem t1289_ok : t1289.ok = true := Tree.ok_node (by decide +kernel) t1288_ok t1291_ok
noncomputable def t1293 : Tree := .node Tree.nil 5478172266 (.app (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1293_ok : t1293.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1294 : Tree := .node t1293 5478172314 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1294_ok : t1294.ok = true := Tree.ok_node (by decide +kernel) t1293_ok rfl
noncomputable def t1296 : Tree := .node Tree.nil 5478173082 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1296_ok : t1296.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1295 : Tree := .node t1294 5478173034 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1296
theorem t1295_ok : t1295.ok = true := Tree.ok_node (by decide +kernel) t1294_ok t1296_ok
noncomputable def t1292 : Tree := .node t1289 5478172074 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) t1295
theorem t1292_ok : t1292.ok = true := Tree.ok_node (by decide +kernel) t1289_ok t1295_ok
noncomputable def t1298 : Tree := .node Tree.nil 5478174954 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1298_ok : t1298.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1299 : Tree := .node t1298 5478175146 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1299_ok : t1299.ok = true := Tree.ok_node (by decide +kernel) t1298_ok rfl
noncomputable def t1301 : Tree := .node Tree.nil 5478175386 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1301_ok : t1301.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1300 : Tree := .node t1299 5478175338 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1301
theorem t1300_ok : t1300.ok = true := Tree.ok_node (by decide +kernel) t1299_ok t1301_ok
noncomputable def t1303 : Tree := .node Tree.nil 5478177354 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1303_ok : t1303.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1304 : Tree := .node t1303 5478179898 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1304_ok : t1304.ok = true := Tree.ok_node (by decide +kernel) t1303_ok rfl
noncomputable def t1306 : Tree := .node Tree.nil 5478179994 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1306_ok : t1306.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1305 : Tree := .node t1304 5478179946 (.app (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1306
theorem t1305_ok : t1305.ok = true := Tree.ok_node (by decide +kernel) t1304_ok t1306_ok
noncomputable def t1302 : Tree := .node t1300 5478177066 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1305
theorem t1302_ok : t1302.ok = true := Tree.ok_node (by decide +kernel) t1300_ok t1305_ok
noncomputable def t1297 : Tree := .node t1292 5478173850 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1302
theorem t1297_ok : t1297.ok = true := Tree.ok_node (by decide +kernel) t1292_ok t1302_ok
noncomputable def t1286 : Tree := .node t1276 5478170778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1297
theorem t1286_ok : t1286.ok = true := Tree.ok_node (by decide +kernel) t1276_ok t1297_ok
noncomputable def t1308 : Tree := .node Tree.nil 5478180426 (.app (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1308_ok : t1308.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1309 : Tree := .node t1308 5478839834 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1309_ok : t1309.ok = true := Tree.ok_node (by decide +kernel) t1308_ok rfl
noncomputable def t1311 : Tree := .node Tree.nil 5478914586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t1311_ok : t1311.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1312 : Tree := .node t1311 5478916458 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1312_ok : t1312.ok = true := Tree.ok_node (by decide +kernel) t1311_ok rfl
noncomputable def t1310 : Tree := .node t1309 5478902298 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.spine 1 30) t1312
theorem t1310_ok : t1310.ok = true := Tree.ok_node (by decide +kernel) t1309_ok t1312_ok
noncomputable def t1314 : Tree := .node Tree.nil 5519830554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1314_ok : t1314.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1315 : Tree := .node t1314 5520087578 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.var 0))) [0, 0, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1315_ok : t1315.ok = true := Tree.ok_node (by decide +kernel) t1314_ok rfl
noncomputable def t1317 : Tree := .node Tree.nil 5520187510 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1317_ok : t1317.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1316 : Tree := .node t1315 5520127514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.var 0))) [] (.loop 30) t1317
theorem t1316_ok : t1316.ok = true := Tree.ok_node (by decide +kernel) t1315_ok t1317_ok
noncomputable def t1313 : Tree := .node t1310 5478916506 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1316
theorem t1313_ok : t1313.ok = true := Tree.ok_node (by decide +kernel) t1310_ok t1316_ok
noncomputable def t1319 : Tree := .node Tree.nil 5520187802 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1319_ok : t1319.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1320 : Tree := .node t1319 5520300570 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1320_ok : t1320.ok = true := Tree.ok_node (by decide +kernel) t1319_ok rfl
noncomputable def t1322 : Tree := .node Tree.nil 5520874010 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1322_ok : t1322.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1321 : Tree := .node t1320 5520792090 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.var 0))) [] (.spine 1 30) t1322
theorem t1321_ok : t1321.ok = true := Tree.ok_node (by decide +kernel) t1320_ok t1322_ok
noncomputable def t1324 : Tree := .node Tree.nil 5521173018 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1324_ok : t1324.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1325 : Tree := .node t1324 5521185306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1325_ok : t1325.ok = true := Tree.ok_node (by decide +kernel) t1324_ok rfl
noncomputable def t1327 : Tree := .node Tree.nil 5521187178 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1327_ok : t1327.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1326 : Tree := .node t1325 5521186934 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.loop 30) t1327
theorem t1326_ok : t1326.ok = true := Tree.ok_node (by decide +kernel) t1325_ok t1327_ok
noncomputable def t1323 : Tree := .node t1321 5521123866 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.spine 1 30) t1326
theorem t1323_ok : t1323.ok = true := Tree.ok_node (by decide +kernel) t1321_ok t1326_ok
noncomputable def t1318 : Tree := .node t1313 5520187754 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t1323
theorem t1318_ok : t1318.ok = true := Tree.ok_node (by decide +kernel) t1313_ok t1323_ok
noncomputable def t1329 : Tree := .node Tree.nil 5521369626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1329_ok : t1329.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1330 : Tree := .node t1329 5521381914 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1330_ok : t1330.ok = true := Tree.ok_node (by decide +kernel) t1329_ok rfl
noncomputable def t1332 : Tree := .node Tree.nil 5521383786 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [0, 0] (.spine 3 30) Tree.nil
theorem t1332_ok : t1332.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1333 : Tree := .node t1332 5521383834 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1333_ok : t1333.ok = true := Tree.ok_node (by decide +kernel) t1332_ok rfl
noncomputable def t1331 : Tree := .node t1330 5521383542 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1333
theorem t1331_ok : t1331.ok = true := Tree.ok_node (by decide +kernel) t1330_ok t1333_ok
noncomputable def t1335 : Tree := .node Tree.nil 5521412570 (.app (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1335_ok : t1335.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1336 : Tree := .node t1335 5521413546 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1336_ok : t1336.ok = true := Tree.ok_node (by decide +kernel) t1335_ok rfl
noncomputable def t1338 : Tree := .node Tree.nil 5521413786 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1338_ok : t1338.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1337 : Tree := .node t1336 5521413738 (.app (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1338
theorem t1337_ok : t1337.ok = true := Tree.ok_node (by decide +kernel) t1336_ok t1338_ok
noncomputable def t1334 : Tree := .node t1331 5521412250 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1337
theorem t1334_ok : t1334.ok = true := Tree.ok_node (by decide +kernel) t1331_ok t1337_ok
noncomputable def t1340 : Tree := .node Tree.nil 5521414554 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1340_ok : t1340.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1341 : Tree := .node t1340 5644884506 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1341_ok : t1341.ok = true := Tree.ok_node (by decide +kernel) t1340_ok rfl
noncomputable def t1343 : Tree := .node Tree.nil 5664021018 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1343_ok : t1343.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1342 : Tree := .node t1341 5660875290 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t1343
theorem t1342_ok : t1342.ok = true := Tree.ok_node (by decide +kernel) t1341_ok t1343_ok
noncomputable def t1345 : Tree := .node Tree.nil 5664512538 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1345_ok : t1345.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1346 : Tree := .node t1345 5664514166 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1346_ok : t1346.ok = true := Tree.ok_node (by decide +kernel) t1345_ok rfl
noncomputable def t1348 : Tree := .node Tree.nil 5664514458 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1348_ok : t1348.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1347 : Tree := .node t1346 5664514410 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1348
theorem t1347_ok : t1347.ok = true := Tree.ok_node (by decide +kernel) t1346_ok t1348_ok
noncomputable def t1344 : Tree := .node t1342 5664500250 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1347
theorem t1344_ok : t1344.ok = true := Tree.ok_node (by decide +kernel) t1342_ok t1347_ok
noncomputable def t1339 : Tree := .node t1334 5521414506 (.app (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1344
theorem t1339_ok : t1339.ok = true := Tree.ok_node (by decide +kernel) t1334_ok t1344_ok
noncomputable def t1328 : Tree := .node t1318 5521187226 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [0] (.spine 2 30) t1339
theorem t1328_ok : t1328.ok = true := Tree.ok_node (by decide +kernel) t1318_ok t1339_ok
noncomputable def t1307 : Tree := .node t1286 5478180138 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1328
theorem t1307_ok : t1307.ok = true := Tree.ok_node (by decide +kernel) t1286_ok t1328_ok
noncomputable def t1265 : Tree := .node t1223 5478107754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1307
theorem t1265_ok : t1265.ok = true := Tree.ok_node (by decide +kernel) t1223_ok t1307_ok
noncomputable def t1181 : Tree := .node t1097 5476192886 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) t1265
theorem t1181_ok : t1181.ok = true := Tree.ok_node (by decide +kernel) t1097_ok t1265_ok
noncomputable def t1012 : Tree := .node t843 5445689462 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0, 0] (.loop 30) t1181
theorem t1012_ok : t1012.ok = true := Tree.ok_node (by decide +kernel) t843_ok t1181_ok
noncomputable def t674 : Tree := .node t337 1502716314 (.app (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t1012
theorem t674_ok : t674.ok = true := Tree.ok_node (by decide +kernel) t337_ok t1012_ok
noncomputable def table : Tree := t674
theorem table_ok : table.ok = true := t674_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound32
