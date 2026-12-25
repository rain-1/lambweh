import BLC.Reg
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
noncomputable def t0 : Tree := .node Tree.nil 334362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t0_ok : t0.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1 : Tree := .node t0 5273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1_ok : t1.ok = true := Tree.ok_node (by decide +kernel) t0_ok rfl
noncomputable def t3 : Tree := .node Tree.nil 5347866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t3_ok : t3.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2 : Tree := .node t1 5335578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t3
theorem t2_ok : t2.ok = true := Tree.ok_node (by decide +kernel) t1_ok t3_ok
noncomputable def t5 : Tree := .node Tree.nil 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t6 : Tree := .node t5 5839386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t6_ok : t6.ok = true := Tree.ok_node (by decide +kernel) t5_ok rfl
noncomputable def t8 : Tree := .node Tree.nil 10721818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t8_ok : t8.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t7 : Tree := .node t6 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t8
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t6_ok t8_ok
noncomputable def t4 : Tree := .node t2 5349738 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t7
theorem t4_ok : t4.ok = true := Tree.ok_node (by decide +kernel) t2_ok t7_ok
noncomputable def t10 : Tree := .node Tree.nil 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t11 : Tree := .node t10 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t10_ok rfl
noncomputable def t13 : Tree := .node Tree.nil 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t12 : Tree := .node t11 21343770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) t13
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) t11_ok t13_ok
noncomputable def t15 : Tree := .node Tree.nil 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t16 : Tree := .node t15 24713754 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 2)) [] (.loop 30) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) t15_ok rfl
noncomputable def t18 : Tree := .node Tree.nil 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node t16 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t18
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t16_ok t18_ok
noncomputable def t14 : Tree := .node t12 21469722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [] (.loop 30) t17
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) t12_ok t17_ok
noncomputable def t9 : Tree := .node t4 12130842 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) t14
theorem t9_ok : t9.ok = true := Tree.ok_node (by decide +kernel) t4_ok t14_ok
noncomputable def t20 : Tree := .node Tree.nil 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t21 : Tree := .node t20 42688026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 3) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1, 2]) Tree.nil
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t20_ok rfl
noncomputable def t23 : Tree := .node Tree.nil 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t22 : Tree := .node t21 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t23
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) t21_ok t23_ok
noncomputable def t25 : Tree := .node Tree.nil 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t26 : Tree := .node t25 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) t25_ok rfl
noncomputable def t28 : Tree := .node Tree.nil 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t27 : Tree := .node t26 42965530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 3)))) [] (.loop 30) t28
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) t26_ok t28_ok
noncomputable def t24 : Tree := .node t22 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t27
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) t22_ok t27_ok
noncomputable def t30 : Tree := .node Tree.nil 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t31 : Tree := .node t30 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) t30_ok rfl
noncomputable def t33 : Tree := .node Tree.nil 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t32 : Tree := .node t31 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t33
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t31_ok t33_ok
noncomputable def t35 : Tree := .node Tree.nil 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t37 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t36 : Tree := .node t35 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t37
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t35_ok t37_ok
noncomputable def t34 : Tree := .node t32 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t36
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t32_ok t36_ok
noncomputable def t29 : Tree := .node t24 49879578 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 3)) [] (.loop 30) t34
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) t24_ok t34_ok
noncomputable def t19 : Tree := .node t9 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t29
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) t9_ok t29_ok
noncomputable def t39 : Tree := .node Tree.nil 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t40 : Tree := .node t39 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok rfl
noncomputable def t42 : Tree := .node Tree.nil 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t41 : Tree := .node t40 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t42
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) t40_ok t42_ok
noncomputable def t44 : Tree := .node Tree.nil 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t45 : Tree := .node t44 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) t44_ok rfl
noncomputable def t47 : Tree := .node Tree.nil 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t46 : Tree := .node t45 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t47
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) t45_ok t47_ok
noncomputable def t43 : Tree := .node t41 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t46
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) t41_ok t46_ok
noncomputable def t49 : Tree := .node Tree.nil 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t50 : Tree := .node t49 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) t49_ok rfl
noncomputable def t52 : Tree := .node Tree.nil 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t51 : Tree := .node t50 85577882 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) t52
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) t50_ok t52_ok
noncomputable def t54 : Tree := .node Tree.nil 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t56 : Tree := .node Tree.nil 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t55 : Tree := .node t54 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t56
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) t54_ok t56_ok
noncomputable def t53 : Tree := .node t51 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t55
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) t51_ok t55_ok
noncomputable def t48 : Tree := .node t43 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t53
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) t43_ok t53_ok
noncomputable def t58 : Tree := .node Tree.nil 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t59 : Tree := .node t58 87628314 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 2))) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) t58_ok rfl
noncomputable def t61 : Tree := .node Tree.nil 93353498 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t60 : Tree := .node t59 90774042 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) t61
theorem t60_ok : t60.ok = true := Tree.ok_node (by decide +kernel) t59_ok t61_ok
noncomputable def t63 : Tree := .node Tree.nil 93428250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t63_ok : t63.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t64 : Tree := .node t63 93430122 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t64_ok : t64.ok = true := Tree.ok_node (by decide +kernel) t63_ok rfl
noncomputable def t66 : Tree := .node Tree.nil 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t65 : Tree := .node t64 93430170 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t66
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) t64_ok t66_ok
noncomputable def t62 : Tree := .node t60 93415962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) t65
theorem t62_ok : t62.ok = true := Tree.ok_node (by decide +kernel) t60_ok t65_ok
noncomputable def t68 : Tree := .node Tree.nil 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t69 : Tree := .node t68 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) t68_ok rfl
noncomputable def t71 : Tree := .node Tree.nil 168739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t70 : Tree := .node t69 168739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t71
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) t69_ok t71_ok
noncomputable def t73 : Tree := .node Tree.nil 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t75 : Tree := .node Tree.nil 170367514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 3))))) [] (.loop 30) Tree.nil
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t74 : Tree := .node t73 170112538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) t75
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) t73_ok t75_ok
noncomputable def t72 : Tree := .node t70 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t74
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) t70_ok t74_ok
noncomputable def t67 : Tree := .node t62 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t72
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) t62_ok t72_ok
noncomputable def t57 : Tree := .node t48 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t67
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) t48_ok t67_ok
noncomputable def t38 : Tree := .node t19 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t57
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) t19_ok t57_ok
noncomputable def t77 : Tree := .node Tree.nil 170613274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t78 : Tree := .node t77 170710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) t77_ok rfl
noncomputable def t80 : Tree := .node Tree.nil 170736154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t79 : Tree := .node t78 170735130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t80
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) t78_ok t80_ok
noncomputable def t82 : Tree := .node Tree.nil 170738586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t83 : Tree := .node t82 170745974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) t82_ok rfl
noncomputable def t85 : Tree := .node Tree.nil 170746266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t84 : Tree := .node t83 170746218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) t85
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) t83_ok t85_ok
noncomputable def t81 : Tree := .node t79 170738390 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t84
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) t79_ok t84_ok
noncomputable def t87 : Tree := .node Tree.nil 170813978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t88 : Tree := .node t87 170826266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) t87_ok rfl
noncomputable def t90 : Tree := .node Tree.nil 171103770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t89 : Tree := .node t88 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t90
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t88_ok t90_ok
noncomputable def t92 : Tree := .node Tree.nil 171131802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t94 : Tree := .node Tree.nil 171167898 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 2)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t93 : Tree := .node t92 171153946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) t94
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) t92_ok t94_ok
noncomputable def t91 : Tree := .node t89 171131606 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t93
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) t89_ok t93_ok
noncomputable def t86 : Tree := .node t81 170760730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) t91
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) t81_ok t91_ok
noncomputable def t96 : Tree := .node Tree.nil 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t97 : Tree := .node t96 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) t96_ok rfl
noncomputable def t99 : Tree := .node Tree.nil 171191130 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t98 : Tree := .node t97 171191126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t99
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) t97_ok t99_ok
noncomputable def t101 : Tree := .node Tree.nil 171191606 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node t101 171191610 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) t101_ok rfl
noncomputable def t104 : Tree := .node Tree.nil 171191914 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t103 : Tree := .node t102 171191706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t104
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) t102_ok t104_ok
noncomputable def t100 : Tree := .node t98 171191510 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t103
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) t98_ok t103_ok
noncomputable def t106 : Tree := .node Tree.nil 171193046 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t107 : Tree := .node t106 171193242 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) t106_ok rfl
noncomputable def t109 : Tree := .node Tree.nil 171194778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t108 : Tree := .node t107 171194730 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t109
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) t107_ok t109_ok
noncomputable def t111 : Tree := .node Tree.nil 171547162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t113 : Tree := .node Tree.nil 171549034 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) Tree.nil
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t112 : Tree := .node t111 171548790 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) t113
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) t111_ok t113_ok
noncomputable def t110 : Tree := .node t108 171534874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) t112
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) t108_ok t112_ok
noncomputable def t105 : Tree := .node t100 171191962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t110
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) t100_ok t110_ok
noncomputable def t95 : Tree := .node t86 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t105
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) t86_ok t105_ok
noncomputable def t115 : Tree := .node Tree.nil 175708698 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 3))) [] (.loop 30) Tree.nil
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t116 : Tree := .node t115 182000154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.var 0))) [] (.loop 30) Tree.nil
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) t115_ok rfl
noncomputable def t118 : Tree := .node Tree.nil 186832410 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t117 : Tree := .node t116 183048730 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 1))) [] (.loop 30) t118
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) t116_ok t118_ok
noncomputable def t120 : Tree := .node Tree.nil 188291610 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.var 0)) [] (.loop 30) Tree.nil
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t121 : Tree := .node t120 194016794 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 1)) [] (.loop 30) Tree.nil
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) t120_ok rfl
noncomputable def t123 : Tree := .node Tree.nil 194091546 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t123_ok : t123.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t122 : Tree := .node t121 194079258 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 1)) [] (.loop 30) t123
theorem t122_ok : t122.ok = true := Tree.ok_node (by decide +kernel) t121_ok t123_ok
noncomputable def t119 : Tree := .node t117 186882586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) t122
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) t117_ok t122_ok
noncomputable def t125 : Tree := .node Tree.nil 194093466 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t125_ok : t125.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t126 : Tree := .node t125 194583066 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 1)) [] (.loop 30) Tree.nil
theorem t126_ok : t126.ok = true := Tree.ok_node (by decide +kernel) t125_ok rfl
noncomputable def t128 : Tree := .node Tree.nil 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t128_ok : t128.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t127 : Tree := .node t126 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t128
theorem t127_ok : t127.ok = true := Tree.ok_node (by decide +kernel) t126_ok t128_ok
noncomputable def t130 : Tree := .node Tree.nil 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t130_ok : t130.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t132 : Tree := .node Tree.nil 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t132_ok : t132.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t131 : Tree := .node t130 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t132
theorem t131_ok : t131.ok = true := Tree.ok_node (by decide +kernel) t130_ok t132_ok
noncomputable def t129 : Tree := .node t127 337079834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 2) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [1]) t131
theorem t129_ok : t129.ok = true := Tree.ok_node (by decide +kernel) t127_ok t131_ok
noncomputable def t124 : Tree := .node t119 194093418 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) t129
theorem t124_ok : t124.ok = true := Tree.ok_node (by decide +kernel) t119_ok t129_ok
noncomputable def t134 : Tree := .node Tree.nil 337479578 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t134_ok : t134.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t135 : Tree := .node t134 337540634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 2))))) [] (.loop 30) Tree.nil
theorem t135_ok : t135.ok = true := Tree.ok_node (by decide +kernel) t134_ok rfl
noncomputable def t137 : Tree := .node Tree.nil 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t137_ok : t137.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t136 : Tree := .node t135 339286554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 2)))) [] (.loop 30) t137
theorem t136_ok : t136.ok = true := Tree.ok_node (by decide +kernel) t135_ok t137_ok
noncomputable def t139 : Tree := .node Tree.nil 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t139_ok : t139.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t140 : Tree := .node t139 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t140_ok : t140.ok = true := Tree.ok_node (by decide +kernel) t139_ok rfl
noncomputable def t142 : Tree := .node Tree.nil 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t142_ok : t142.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t141 : Tree := .node t140 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t142
theorem t141_ok : t141.ok = true := Tree.ok_node (by decide +kernel) t140_ok t142_ok
noncomputable def t138 : Tree := .node t136 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t141
theorem t138_ok : t138.ok = true := Tree.ok_node (by decide +kernel) t136_ok t141_ok
noncomputable def t144 : Tree := .node Tree.nil 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t144_ok : t144.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t145 : Tree := .node t144 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t145_ok : t145.ok = true := Tree.ok_node (by decide +kernel) t144_ok rfl
noncomputable def t147 : Tree := .node Tree.nil 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t147_ok : t147.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t146 : Tree := .node t145 340225562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [0, 2]) t147
theorem t146_ok : t146.ok = true := Tree.ok_node (by decide +kernel) t145_ok t147_ok
noncomputable def t149 : Tree := .node Tree.nil 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t149_ok : t149.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t151 : Tree := .node Tree.nil 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t151_ok : t151.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t150 : Tree := .node t149 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) t151
theorem t150_ok : t150.ok = true := Tree.ok_node (by decide +kernel) t149_ok t151_ok
noncomputable def t148 : Tree := .node t146 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t150
theorem t148_ok : t148.ok = true := Tree.ok_node (by decide +kernel) t146_ok t150_ok
noncomputable def t143 : Tree := .node t138 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t148
theorem t143_ok : t143.ok = true := Tree.ok_node (by decide +kernel) t138_ok t148_ok
noncomputable def t133 : Tree := .node t124 337479086 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t143
theorem t133_ok : t133.ok = true := Tree.ok_node (by decide +kernel) t124_ok t143_ok
noncomputable def t114 : Tree := .node t95 171549082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t133
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) t95_ok t133_ok
noncomputable def t76 : Tree := .node t38 170612250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) t114
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) t38_ok t114_ok
noncomputable def t153 : Tree := .node Tree.nil 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t153_ok : t153.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t154 : Tree := .node t153 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t154_ok : t154.ok = true := Tree.ok_node (by decide +kernel) t153_ok rfl
noncomputable def t156 : Tree := .node Tree.nil 341227034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0]) Tree.nil
theorem t156_ok : t156.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t155 : Tree := .node t154 341224986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0, 1]) t156
theorem t155_ok : t155.ok = true := Tree.ok_node (by decide +kernel) t154_ok t156_ok
noncomputable def t158 : Tree := .node Tree.nil 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t158_ok : t158.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t159 : Tree := .node t158 341421594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0, 1]) Tree.nil
theorem t159_ok : t159.ok = true := Tree.ok_node (by decide +kernel) t158_ok rfl
noncomputable def t161 : Tree := .node Tree.nil 341470746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t161_ok : t161.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t160 : Tree := .node t159 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t161
theorem t160_ok : t160.ok = true := Tree.ok_node (by decide +kernel) t159_ok t161_ok
noncomputable def t157 : Tree := .node t155 341228058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 2) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0, 1]) t160
theorem t157_ok : t157.ok = true := Tree.ok_node (by decide +kernel) t155_ok t160_ok
noncomputable def t163 : Tree := .node Tree.nil 341473818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 2)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0, 1]) Tree.nil
theorem t163_ok : t163.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t164 : Tree := .node t163 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t164_ok : t164.ok = true := Tree.ok_node (by decide +kernel) t163_ok rfl
noncomputable def t166 : Tree := .node Tree.nil 341477274 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t166_ok : t166.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t165 : Tree := .node t164 341476782 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t166
theorem t165_ok : t165.ok = true := Tree.ok_node (by decide +kernel) t164_ok t166_ok
noncomputable def t168 : Tree := .node Tree.nil 341492634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t168_ok : t168.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t170 : Tree := .node Tree.nil 341500266 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0, 1]) Tree.nil
theorem t170_ok : t170.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t169 : Tree := .node t168 341500022 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1, 2]) t170
theorem t169_ok : t169.ok = true := Tree.ok_node (by decide +kernel) t168_ok t170_ok
noncomputable def t167 : Tree := .node t165 341492438 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [0]) t169
theorem t167_ok : t167.ok = true := Tree.ok_node (by decide +kernel) t165_ok t169_ok
noncomputable def t162 : Tree := .node t157 341472794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t167
theorem t162_ok : t162.ok = true := Tree.ok_node (by decide +kernel) t157_ok t167_ok
noncomputable def t172 : Tree := .node Tree.nil 341547546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 2) (.var 0))))) [] (.loop 30) Tree.nil
theorem t172_ok : t172.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t173 : Tree := .node t172 341628442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t173_ok : t173.ok = true := Tree.ok_node (by decide +kernel) t172_ok rfl
noncomputable def t175 : Tree := .node Tree.nil 341731866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 2))))) [] (.loop 30) Tree.nil
theorem t175_ok : t175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t174 : Tree := .node t173 341678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1))))) [] (.loop 30) t175
theorem t174_ok : t174.ok = true := Tree.ok_node (by decide +kernel) t173_ok t175_ok
noncomputable def t177 : Tree := .node Tree.nil 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t177_ok : t177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t178 : Tree := .node t177 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t178_ok : t178.ok = true := Tree.ok_node (by decide +kernel) t177_ok rfl
noncomputable def t180 : Tree := .node Tree.nil 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t180_ok : t180.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t179 : Tree := .node t178 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t180
theorem t179_ok : t179.ok = true := Tree.ok_node (by decide +kernel) t178_ok t180_ok
noncomputable def t176 : Tree := .node t174 341744154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 2))))) [] (.loop 30) t179
theorem t176_ok : t176.ok = true := Tree.ok_node (by decide +kernel) t174_ok t179_ok
noncomputable def t182 : Tree := .node Tree.nil 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t182_ok : t182.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t183 : Tree := .node t182 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t183_ok : t183.ok = true := Tree.ok_node (by decide +kernel) t182_ok rfl
noncomputable def t185 : Tree := .node Tree.nil 342263706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t185_ok : t185.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t184 : Tree := .node t183 342263214 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t185
theorem t184_ok : t184.ok = true := Tree.ok_node (by decide +kernel) t183_ok t185_ok
noncomputable def t187 : Tree := .node Tree.nil 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t187_ok : t187.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t189 : Tree := .node Tree.nil 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t189_ok : t189.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t188 : Tree := .node t187 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t189
theorem t188_ok : t188.ok = true := Tree.ok_node (by decide +kernel) t187_ok t189_ok
noncomputable def t186 : Tree := .node t184 342333978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 2)) (.var 0)))) [] (.loop 30) t188
theorem t186_ok : t186.ok = true := Tree.ok_node (by decide +kernel) t184_ok t188_ok
noncomputable def t181 : Tree := .node t176 342208026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0, 1]) t186
theorem t181_ok : t181.ok = true := Tree.ok_node (by decide +kernel) t176_ok t186_ok
noncomputable def t171 : Tree := .node t162 341500314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0, 1]) t181
theorem t171_ok : t171.ok = true := Tree.ok_node (by decide +kernel) t162_ok t181_ok
noncomputable def t191 : Tree := .node Tree.nil 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t191_ok : t191.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t192 : Tree := .node t191 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t192_ok : t192.ok = true := Tree.ok_node (by decide +kernel) t191_ok rfl
noncomputable def t194 : Tree := .node Tree.nil 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t194_ok : t194.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t193 : Tree := .node t192 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t194
theorem t193_ok : t193.ok = true := Tree.ok_node (by decide +kernel) t192_ok t194_ok
noncomputable def t196 : Tree := .node Tree.nil 342382266 (.app (.lam (.app (.var 0) (.app (.var 2) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t196_ok : t196.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t197 : Tree := .node t196 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t197_ok : t197.ok = true := Tree.ok_node (by decide +kernel) t196_ok rfl
noncomputable def t199 : Tree := .node Tree.nil 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t199_ok : t199.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t198 : Tree := .node t197 342383022 (.app (.lam (.app (.var 2) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t199
theorem t198_ok : t198.ok = true := Tree.ok_node (by decide +kernel) t197_ok t199_ok
noncomputable def t195 : Tree := .node t193 342382254 (.app (.lam (.app (.var 2) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t198
theorem t195_ok : t195.ok = true := Tree.ok_node (by decide +kernel) t193_ok t198_ok
noncomputable def t201 : Tree := .node Tree.nil 342383226 (.app (.lam (.app (.app (.var 0) (.var 2)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t201_ok : t201.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t202 : Tree := .node t201 342383514 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 2) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t202_ok : t202.ok = true := Tree.ok_node (by decide +kernel) t201_ok rfl
noncomputable def t204 : Tree := .node Tree.nil 342384282 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t204_ok : t204.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t203 : Tree := .node t202 342384234 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t204
theorem t203_ok : t203.ok = true := Tree.ok_node (by decide +kernel) t202_ok t204_ok
noncomputable def t206 : Tree := .node Tree.nil 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t206_ok : t206.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t208 : Tree := .node Tree.nil 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t208_ok : t208.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t207 : Tree := .node t206 342386094 (.app (.lam (.app (.app (.var 2) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t208
theorem t207_ok : t207.ok = true := Tree.ok_node (by decide +kernel) t206_ok t208_ok
noncomputable def t205 : Tree := .node t203 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t207
theorem t205_ok : t205.ok = true := Tree.ok_node (by decide +kernel) t203_ok t207_ok
noncomputable def t200 : Tree := .node t195 342383214 (.app (.lam (.app (.app (.var 2) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t205
theorem t200_ok : t200.ok = true := Tree.ok_node (by decide +kernel) t195_ok t205_ok
noncomputable def t210 : Tree := .node Tree.nil 342391146 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 2))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t210_ok : t210.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t211 : Tree := .node t210 342391194 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 2))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t211_ok : t211.ok = true := Tree.ok_node (by decide +kernel) t210_ok rfl
noncomputable def t213 : Tree := .node Tree.nil 343070234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t213_ok : t213.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t212 : Tree := .node t211 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t213
theorem t212_ok : t212.ok = true := Tree.ok_node (by decide +kernel) t211_ok t213_ok
noncomputable def t215 : Tree := .node Tree.nil 343098266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t215_ok : t215.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t216 : Tree := .node t215 343120410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t216_ok : t216.ok = true := Tree.ok_node (by decide +kernel) t215_ok rfl
noncomputable def t218 : Tree := .node Tree.nil 343513626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 2)))) [] (.loop 30) Tree.nil
theorem t218_ok : t218.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t217 : Tree := .node t216 343501338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 2)))) [] (.loop 30) t218
theorem t217_ok : t217.ok = true := Tree.ok_node (by decide +kernel) t216_ok t218_ok
noncomputable def t214 : Tree := .node t212 343098070 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 1] (.loop 30) t217
theorem t214_ok : t214.ok = true := Tree.ok_node (by decide +kernel) t212_ok t217_ok
noncomputable def t220 : Tree := .node Tree.nil 343515498 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0, 0] (.spine 2 30) Tree.nil
theorem t220_ok : t220.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t221 : Tree := .node t220 343515546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0] (.spine 1 30) Tree.nil
theorem t221_ok : t221.ok = true := Tree.ok_node (by decide +kernel) t220_ok rfl
noncomputable def t223 : Tree := .node Tree.nil 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t223_ok : t223.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t222 : Tree := .node t221 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t223
theorem t222_ok : t222.ok = true := Tree.ok_node (by decide +kernel) t221_ok t223_ok
noncomputable def t225 : Tree := .node Tree.nil 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t225_ok : t225.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t227 : Tree := .node Tree.nil 345578010 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t227_ok : t227.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t226 : Tree := .node t225 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t227
theorem t226_ok : t226.ok = true := Tree.ok_node (by decide +kernel) t225_ok t227_ok
noncomputable def t224 : Tree := .node t222 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) t226
theorem t224_ok : t224.ok = true := Tree.ok_node (by decide +kernel) t222_ok t226_ok
noncomputable def t219 : Tree := .node t214 343515254 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0, 0] (.loop 30) t224
theorem t219_ok : t219.ok = true := Tree.ok_node (by decide +kernel) t214_ok t224_ok
noncomputable def t209 : Tree := .node t200 342386586 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 2)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t219
theorem t209_ok : t209.ok = true := Tree.ok_node (by decide +kernel) t200_ok t219_ok
noncomputable def t190 : Tree := .node t171 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t209
theorem t190_ok : t190.ok = true := Tree.ok_node (by decide +kernel) t171_ok t209_ok
noncomputable def t229 : Tree := .node Tree.nil 355015194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t229_ok : t229.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t230 : Tree := .node t229 366549530 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.var 1))) [] (.loop 30) Tree.nil
theorem t230_ok : t230.ok = true := Tree.ok_node (by decide +kernel) t229_ok rfl
noncomputable def t232 : Tree := .node Tree.nil 373594650 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t232_ok : t232.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t231 : Tree := .node t230 373582362 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) t232
theorem t231_ok : t231.ok = true := Tree.ok_node (by decide +kernel) t230_ok t232_ok
noncomputable def t234 : Tree := .node Tree.nil 373720218 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t234_ok : t234.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t235 : Tree := .node t234 373791258 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t235_ok : t235.ok = true := Tree.ok_node (by decide +kernel) t234_ok rfl
noncomputable def t237 : Tree := .node Tree.nil 388159002 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 1)) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t237_ok : t237.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t236 : Tree := .node t235 373889562 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.var 0)) [] (.loop 30) t237
theorem t236_ok : t236.ok = true := Tree.ok_node (by decide +kernel) t235_ok t237_ok
noncomputable def t233 : Tree := .node t231 373665306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0, 1]) t236
theorem t233_ok : t233.ok = true := Tree.ok_node (by decide +kernel) t231_ok t236_ok
noncomputable def t239 : Tree := .node Tree.nil 389618202 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.var 1)) [] (.loop 30) Tree.nil
theorem t239_ok : t239.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t240 : Tree := .node t239 672733722 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t240_ok : t240.ok = true := Tree.ok_node (by decide +kernel) t239_ok rfl
noncomputable def t242 : Tree := .node Tree.nil 673437210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t242_ok : t242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t241 : Tree := .node t240 673412634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.sloop 1 16) t242
theorem t241_ok : t241.ok = true := Tree.ok_node (by decide +kernel) t240_ok t242_ok
noncomputable def t244 : Tree := .node Tree.nil 674160154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 3) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [0, 2]) Tree.nil
theorem t244_ok : t244.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t246 : Tree := .node Tree.nil 674455962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t246_ok : t246.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t245 : Tree := .node t244 674448186 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t246
theorem t245_ok : t245.ok = true := Tree.ok_node (by decide +kernel) t244_ok t246_ok
noncomputable def t243 : Tree := .node t241 673609242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [] (.loop 30) t245
theorem t243_ok : t243.ok = true := Tree.ok_node (by decide +kernel) t241_ok t245_ok
noncomputable def t238 : Tree := .node t233 388209178 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 1)) [] (.loop 30) t243
theorem t238_ok : t238.ok = true := Tree.ok_node (by decide +kernel) t233_ok t243_ok
noncomputable def t248 : Tree := .node Tree.nil 674508090 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t248_ok : t248.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t249 : Tree := .node t248 674508442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t249_ok : t249.ok = true := Tree.ok_node (by decide +kernel) t248_ok rfl
noncomputable def t251 : Tree := .node Tree.nil 674869402 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t251_ok : t251.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t250 : Tree := .node t249 674865562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t251
theorem t250_ok : t250.ok = true := Tree.ok_node (by decide +kernel) t249_ok t251_ok
noncomputable def t253 : Tree := .node Tree.nil 674957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t253_ok : t253.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t254 : Tree := .node t253 674957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t254_ok : t254.ok = true := Tree.ok_node (by decide +kernel) t253_ok rfl
noncomputable def t256 : Tree := .node Tree.nil 679025178 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 3)))) [] (.loop 30) Tree.nil
theorem t256_ok : t256.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t255 : Tree := .node t254 675182106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 3))))) [] (.loop 30) t256
theorem t255_ok : t255.ok = true := Tree.ok_node (by decide +kernel) t254_ok t256_ok
noncomputable def t252 : Tree := .node t250 674957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t255
theorem t252_ok : t252.ok = true := Tree.ok_node (by decide +kernel) t250_ok t255_ok
noncomputable def t258 : Tree := .node Tree.nil 679721498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t258_ok : t258.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t259 : Tree := .node t258 679729690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t259_ok : t259.ok = true := Tree.ok_node (by decide +kernel) t258_ok rfl
noncomputable def t261 : Tree := .node Tree.nil 680221210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t261_ok : t261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t260 : Tree := .node t259 679975450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 3)))))) [] (.loop 30) t261
theorem t260_ok : t260.ok = true := Tree.ok_node (by decide +kernel) t259_ok t261_ok
noncomputable def t263 : Tree := .node Tree.nil 680241690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t263_ok : t263.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t265 : Tree := .node Tree.nil 680323610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t265_ok : t265.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t264 : Tree := .node t263 680319514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t265
theorem t264_ok : t264.ok = true := Tree.ok_node (by decide +kernel) t263_ok t265_ok
noncomputable def t262 : Tree := .node t260 680225306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) t264
theorem t262_ok : t262.ok = true := Tree.ok_node (by decide +kernel) t260_ok t264_ok
noncomputable def t257 : Tree := .node t252 679582234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) t262
theorem t257_ok : t257.ok = true := Tree.ok_node (by decide +kernel) t252_ok t262_ok
noncomputable def t247 : Tree := .node t238 674472346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t257
theorem t247_ok : t247.ok = true := Tree.ok_node (by decide +kernel) t238_ok t257_ok
noncomputable def t267 : Tree := .node Tree.nil 680346522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t267_ok : t267.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t268 : Tree := .node t267 680368666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t268_ok : t268.ok = true := Tree.ok_node (by decide +kernel) t267_ok rfl
noncomputable def t270 : Tree := .node Tree.nil 680370538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t270_ok : t270.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t269 : Tree := .node t268 680370294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t270
theorem t269_ok : t269.ok = true := Tree.ok_node (by decide +kernel) t268_ok t270_ok
noncomputable def t272 : Tree := .node Tree.nil 680421914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t272_ok : t272.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t273 : Tree := .node t272 680434202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t273_ok : t273.ok = true := Tree.ok_node (by decide +kernel) t272_ok rfl
noncomputable def t275 : Tree := .node Tree.nil 680436074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t275_ok : t275.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t274 : Tree := .node t273 680435830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t275
theorem t274_ok : t274.ok = true := Tree.ok_node (by decide +kernel) t273_ok t275_ok
noncomputable def t271 : Tree := .node t269 680370586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t274
theorem t271_ok : t271.ok = true := Tree.ok_node (by decide +kernel) t269_ok t274_ok
noncomputable def t277 : Tree := .node Tree.nil 680711706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t277_ok : t277.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t278 : Tree := .node t277 680739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t278_ok : t278.ok = true := Tree.ok_node (by decide +kernel) t277_ok rfl
noncomputable def t280 : Tree := .node Tree.nil 680761882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t280_ok : t280.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t279 : Tree := .node t278 680739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t280
theorem t279_ok : t279.ok = true := Tree.ok_node (by decide +kernel) t278_ok t280_ok
noncomputable def t282 : Tree := .node Tree.nil 681155098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t282_ok : t282.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t284 : Tree := .node Tree.nil 681156970 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) Tree.nil
theorem t284_ok : t284.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t283 : Tree := .node t282 681156726 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) t284
theorem t283_ok : t283.ok = true := Tree.ok_node (by decide +kernel) t282_ok t284_ok
noncomputable def t281 : Tree := .node t279 681142810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) t283
theorem t281_ok : t281.ok = true := Tree.ok_node (by decide +kernel) t279_ok t283_ok
noncomputable def t276 : Tree := .node t271 680436122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t281
theorem t276_ok : t276.ok = true := Tree.ok_node (by decide +kernel) t271_ok t281_ok
noncomputable def t286 : Tree := .node Tree.nil 681793050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [0, 0, 1, 0, 1] (.loop 30) Tree.nil
theorem t286_ok : t286.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t287 : Tree := .node t286 681798170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t287_ok : t287.ok = true := Tree.ok_node (by decide +kernel) t286_ok rfl
noncomputable def t289 : Tree := .node Tree.nil 681891354 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t289_ok : t289.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t288 : Tree := .node t287 681814554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 1 30) t289
theorem t288_ok : t288.ok = true := Tree.ok_node (by decide +kernel) t287_ok t289_ok
noncomputable def t291 : Tree := .node Tree.nil 681994778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t291_ok : t291.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t292 : Tree := .node t291 682007066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t292_ok : t292.ok = true := Tree.ok_node (by decide +kernel) t291_ok rfl
noncomputable def t294 : Tree := .node Tree.nil 682008938 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t294_ok : t294.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t293 : Tree := .node t292 682008694 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t294
theorem t293_ok : t293.ok = true := Tree.ok_node (by decide +kernel) t292_ok t294_ok
noncomputable def t290 : Tree := .node t288 681941530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 0)))))) [] (.loop 30) t293
theorem t290_ok : t290.ok = true := Tree.ok_node (by decide +kernel) t288_ok t293_ok
noncomputable def t296 : Tree := .node Tree.nil 682207770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 4)] 0) Tree.nil
theorem t296_ok : t296.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t297 : Tree := .node t296 682454554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0, 1]) Tree.nil
theorem t297_ok : t297.ok = true := Tree.ok_node (by decide +kernel) t296_ok rfl
noncomputable def t299 : Tree := .node Tree.nil 682781210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t299_ok : t299.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t298 : Tree := .node t297 682456602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 2) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0, 1]) t299
theorem t298_ok : t298.ok = true := Tree.ok_node (by decide +kernel) t297_ok t299_ok
noncomputable def t301 : Tree := .node Tree.nil 682924570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t301_ok : t301.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t303 : Tree := .node Tree.nil 682946074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t303_ok : t303.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t302 : Tree := .node t301 682938522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t303
theorem t302_ok : t302.ok = true := Tree.ok_node (by decide +kernel) t301_ok t303_ok
noncomputable def t300 : Tree := .node t298 682923546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t302
theorem t300_ok : t300.ok = true := Tree.ok_node (by decide +kernel) t298_ok t302_ok
noncomputable def t295 : Tree := .node t290 682008986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t300
theorem t295_ok : t295.ok = true := Tree.ok_node (by decide +kernel) t290_ok t300_ok
noncomputable def t285 : Tree := .node t276 681157018 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t295
theorem t285_ok : t285.ok = true := Tree.ok_node (by decide +kernel) t276_ok t295_ok
noncomputable def t266 : Tree := .node t247 680346326 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [0, 1] (.loop 30) t285
theorem t266_ok : t266.ok = true := Tree.ok_node (by decide +kernel) t247_ok t285_ok
noncomputable def t228 : Tree := .node t190 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t266
theorem t228_ok : t228.ok = true := Tree.ok_node (by decide +kernel) t190_ok t266_ok
noncomputable def t152 : Tree := .node t76 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t228
theorem t152_ok : t152.ok = true := Tree.ok_node (by decide +kernel) t76_ok t228_ok
noncomputable def t305 : Tree := .node Tree.nil 682952922 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t305_ok : t305.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t306 : Tree := .node t305 682952938 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t306_ok : t306.ok = true := Tree.ok_node (by decide +kernel) t305_ok rfl
noncomputable def t308 : Tree := .node Tree.nil 682953322 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t308_ok : t308.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t307 : Tree := .node t306 682953114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t308
theorem t307_ok : t307.ok = true := Tree.ok_node (by decide +kernel) t306_ok t308_ok
noncomputable def t310 : Tree := .node Tree.nil 682984602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t310_ok : t310.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t311 : Tree := .node t310 682984878 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [0, 0]) Tree.nil
theorem t311_ok : t311.ok = true := Tree.ok_node (by decide +kernel) t310_ok rfl
noncomputable def t313 : Tree := .node Tree.nil 683000534 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [1, 1]) Tree.nil
theorem t313_ok : t313.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t312 : Tree := .node t311 682985370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t313
theorem t312_ok : t312.ok = true := Tree.ok_node (by decide +kernel) t311_ok t313_ok
noncomputable def t309 : Tree := .node t307 682953882 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t312
theorem t309_ok : t309.ok = true := Tree.ok_node (by decide +kernel) t307_ok t312_ok
noncomputable def t315 : Tree := .node Tree.nil 683257370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.rcyc [1, 0, 0] [0, 1]) Tree.nil
theorem t315_ok : t315.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t316 : Tree := .node t315 683383322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 2) (.var 1))))) [] (.loop 30) Tree.nil
theorem t316_ok : t316.ok = true := Tree.ok_node (by decide +kernel) t315_ok rfl
noncomputable def t318 : Tree := .node Tree.nil 683514394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 2))))) [] (.loop 30) Tree.nil
theorem t318_ok : t318.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t317 : Tree := .node t316 683464218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 2))))) [0, 0] (.rcyc [1, 0, 0] [0, 1]) t318
theorem t317_ok : t317.ok = true := Tree.ok_node (by decide +kernel) t316_ok t318_ok
noncomputable def t320 : Tree := .node Tree.nil 684251674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t320_ok : t320.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t322 : Tree := .node Tree.nil 684300826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t322_ok : t322.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t321 : Tree := .node t320 684255770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 1 30) t322
theorem t321_ok : t321.ok = true := Tree.ok_node (by decide +kernel) t320_ok t322_ok
noncomputable def t319 : Tree := .node t317 684216474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t321
theorem t319_ok : t319.ok = true := Tree.ok_node (by decide +kernel) t317_ok t321_ok
noncomputable def t314 : Tree := .node t309 683000730 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0, 1]) t319
theorem t314_ok : t314.ok = true := Tree.ok_node (by decide +kernel) t309_ok t319_ok
noncomputable def t324 : Tree := .node Tree.nil 684302698 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t324_ok : t324.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t325 : Tree := .node t324 684302746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t325_ok : t325.ok = true := Tree.ok_node (by decide +kernel) t324_ok rfl
noncomputable def t327 : Tree := .node Tree.nil 684354074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t327_ok : t327.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t326 : Tree := .node t325 684314778 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0)))) [] (.loop 30) t327
theorem t326_ok : t326.ok = true := Tree.ok_node (by decide +kernel) t325_ok t327_ok
noncomputable def t329 : Tree := .node Tree.nil 684497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t329_ok : t329.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t330 : Tree := .node t329 684511386 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t330_ok : t330.ok = true := Tree.ok_node (by decide +kernel) t329_ok rfl
noncomputable def t332 : Tree := .node Tree.nil 684525786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t332_ok : t332.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t331 : Tree := .node t330 684524150 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t332
theorem t331_ok : t331.ok = true := Tree.ok_node (by decide +kernel) t330_ok t332_ok
noncomputable def t328 : Tree := .node t326 684413082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t331
theorem t328_ok : t328.ok = true := Tree.ok_node (by decide +kernel) t326_ok t331_ok
noncomputable def t334 : Tree := .node Tree.nil 684525978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t334_ok : t334.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t335 : Tree := .node t334 684526186 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t335_ok : t335.ok = true := Tree.ok_node (by decide +kernel) t334_ok rfl
noncomputable def t337 : Tree := .node Tree.nil 684753306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t337_ok : t337.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t336 : Tree := .node t335 684526746 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t337
theorem t336_ok : t336.ok = true := Tree.ok_node (by decide +kernel) t335_ok t337_ok
noncomputable def t339 : Tree := .node Tree.nil 684756634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t339_ok : t339.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t341 : Tree := .node Tree.nil 684759450 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t341_ok : t341.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t340 : Tree := .node t339 684759402 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t341
theorem t340_ok : t340.ok = true := Tree.ok_node (by decide +kernel) t339_ok t341_ok
noncomputable def t338 : Tree := .node t336 684756378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t340
theorem t338_ok : t338.ok = true := Tree.ok_node (by decide +kernel) t336_ok t340_ok
noncomputable def t333 : Tree := .node t328 684525802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) t338
theorem t333_ok : t333.ok = true := Tree.ok_node (by decide +kernel) t328_ok t338_ok
noncomputable def t323 : Tree := .node t314 684302454 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t333
theorem t323_ok : t323.ok = true := Tree.ok_node (by decide +kernel) t314_ok t333_ok
noncomputable def t343 : Tree := .node Tree.nil 684762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t343_ok : t343.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t344 : Tree := .node t343 684762730 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t344_ok : t344.ok = true := Tree.ok_node (by decide +kernel) t343_ok rfl
noncomputable def t346 : Tree := .node Tree.nil 684763562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t346_ok : t346.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t345 : Tree := .node t344 684762778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t346
theorem t345_ok : t345.ok = true := Tree.ok_node (by decide +kernel) t344_ok t346_ok
noncomputable def t348 : Tree := .node Tree.nil 684766362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t348_ok : t348.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t349 : Tree := .node t348 684771546 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t349_ok : t349.ok = true := Tree.ok_node (by decide +kernel) t348_ok rfl
noncomputable def t351 : Tree := .node Tree.nil 684771738 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t351_ok : t351.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t350 : Tree := .node t349 684771562 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t351
theorem t350_ok : t350.ok = true := Tree.ok_node (by decide +kernel) t349_ok t351_ok
noncomputable def t347 : Tree := .node t345 684765802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t350
theorem t347_ok : t347.ok = true := Tree.ok_node (by decide +kernel) t345_ok t350_ok
noncomputable def t353 : Tree := .node Tree.nil 684772506 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t353_ok : t353.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t354 : Tree := .node t353 685316634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.var 0)))) [] (.loop 30) Tree.nil
theorem t354_ok : t354.ok = true := Tree.ok_node (by decide +kernel) t353_ok rfl
noncomputable def t356 : Tree := .node Tree.nil 686070298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t356_ok : t356.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t355 : Tree := .node t354 686058010 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 1)))) [] (.loop 30) t356
theorem t355_ok : t355.ok = true := Tree.ok_node (by decide +kernel) t354_ok t356_ok
noncomputable def t358 : Tree := .node Tree.nil 686195866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t358_ok : t358.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t360 : Tree := .node Tree.nil 686196634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 2))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t360_ok : t360.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t359 : Tree := .node t358 686196142 (.app (.lam (.app (.var 2) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 1] (.loop 30) t360
theorem t359_ok : t359.ok = true := Tree.ok_node (by decide +kernel) t358_ok t360_ok
noncomputable def t357 : Tree := .node t355 686140954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 2) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.rcyc [0, 0, 1] [0, 1]) t359
theorem t357_ok : t357.ok = true := Tree.ok_node (by decide +kernel) t355_ok t359_ok
noncomputable def t352 : Tree := .node t347 684771946 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t357
theorem t352_ok : t352.ok = true := Tree.ok_node (by decide +kernel) t347_ok t357_ok
noncomputable def t362 : Tree := .node Tree.nil 686365210 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 1)))) [] (.loop 30) Tree.nil
theorem t362_ok : t362.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t363 : Tree := .node t362 687003162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 2)))) [0] (.rcyc [0, 0, 1] [0, 1]) Tree.nil
theorem t363_ok : t363.ok = true := Tree.ok_node (by decide +kernel) t362_ok rfl
noncomputable def t365 : Tree := .node Tree.nil 687031194 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [] (.loop 30) Tree.nil
theorem t365_ok : t365.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t364 : Tree := .node t363 687030998 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [0, 1] (.loop 30) t365
theorem t364_ok : t364.ok = true := Tree.ok_node (by decide +kernel) t363_ok t365_ok
noncomputable def t367 : Tree := .node Tree.nil 690148890 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t367_ok : t367.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t368 : Tree := .node t367 690199066 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t368_ok : t368.ok = true := Tree.ok_node (by decide +kernel) t367_ok rfl
noncomputable def t370 : Tree := .node Tree.nil 697333274 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t370_ok : t370.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t369 : Tree := .node t368 691608090 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.lam (.var 0))) [] (.loop 30) t370
theorem t369_ok : t369.ok = true := Tree.ok_node (by decide +kernel) t368_ok t370_ok
noncomputable def t366 : Tree := .node t364 687053338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 2)))) [] (.loop 30) t369
theorem t366_ok : t366.ok = true := Tree.ok_node (by decide +kernel) t364_ok t369_ok
noncomputable def t372 : Tree := .node Tree.nil 697408026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t372_ok : t372.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t373 : Tree := .node t372 697409898 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t373_ok : t373.ok = true := Tree.ok_node (by decide +kernel) t372_ok rfl
noncomputable def t375 : Tree := .node Tree.nil 697899546 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t375_ok : t375.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t374 : Tree := .node t373 697409946 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) t375
theorem t374_ok : t374.ok = true := Tree.ok_node (by decide +kernel) t373_ok t375_ok
noncomputable def t377 : Tree := .node Tree.nil 711531034 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t377_ok : t377.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t379 : Tree := .node Tree.nil 747170330 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t379_ok : t379.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t378 : Tree := .node t377 747166234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t379
theorem t378_ok : t378.ok = true := Tree.ok_node (by decide +kernel) t377_ok t379_ok
noncomputable def t376 : Tree := .node t374 710482458 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.lam (.var 0)))) [] (.loop 30) t378
theorem t376_ok : t376.ok = true := Tree.ok_node (by decide +kernel) t374_ok t378_ok
noncomputable def t371 : Tree := .node t366 697395738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 1))) [] (.spine 1 30) t376
theorem t371_ok : t371.ok = true := Tree.ok_node (by decide +kernel) t366_ok t376_ok
noncomputable def t361 : Tree := .node t352 686266906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 2)) (.var 1)))) [] (.loop 30) t371
theorem t361_ok : t361.ok = true := Tree.ok_node (by decide +kernel) t352_ok t371_ok
noncomputable def t342 : Tree := .node t323 684761962 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t361
theorem t342_ok : t342.ok = true := Tree.ok_node (by decide +kernel) t323_ok t361_ok
noncomputable def t381 : Tree := .node Tree.nil 747268634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t381_ok : t381.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t382 : Tree := .node t381 747411994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t382_ok : t382.ok = true := Tree.ok_node (by decide +kernel) t381_ok rfl
noncomputable def t384 : Tree := .node Tree.nil 747440538 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t384_ok : t384.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t383 : Tree := .node t382 747425946 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) t384
theorem t383_ok : t383.ok = true := Tree.ok_node (by decide +kernel) t382_ok t384_ok
noncomputable def t386 : Tree := .node Tree.nil 747441306 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t386_ok : t386.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t387 : Tree := .node t386 748231194 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) (.var 0)) [] (.loop 30) Tree.nil
theorem t387_ok : t387.ok = true := Tree.ok_node (by decide +kernel) t386_ok rfl
noncomputable def t389 : Tree := .node Tree.nil 776247834 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.var 1)) [] (.loop 30) Tree.nil
theorem t389_ok : t389.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t388 : Tree := .node t387 776235546 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.var 1)) [] (.loop 30) t389
theorem t388_ok : t388.ok = true := Tree.ok_node (by decide +kernel) t387_ok t389_ok
noncomputable def t385 : Tree := .node t383 747440746 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t388
theorem t385_ok : t385.ok = true := Tree.ok_node (by decide +kernel) t383_ok t388_ok
noncomputable def t391 : Tree := .node Tree.nil 776373402 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t391_ok : t391.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t392 : Tree := .node t391 776444442 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t392_ok : t392.ok = true := Tree.ok_node (by decide +kernel) t391_ok rfl
noncomputable def t394 : Tree := .node Tree.nil 1342692890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.lam (.app (.var 3) (.var 3))))))) [] (.loop 30) Tree.nil
theorem t394_ok : t394.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t393 : Tree := .node t392 776542746 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.var 1)) [] (.loop 30) t394
theorem t393_ok : t393.ok = true := Tree.ok_node (by decide +kernel) t392_ok t394_ok
noncomputable def t396 : Tree := .node Tree.nil 1343335962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t396_ok : t396.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t398 : Tree := .node Tree.nil 1343876634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t398_ok : t398.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t397 : Tree := .node t396 1343732250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 0) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) t398
theorem t397_ok : t397.ok = true := Tree.ok_node (by decide +kernel) t396_ok t398_ok
noncomputable def t395 : Tree := .node t393 1342773786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 0)))))) [] (.loop 30) t397
theorem t395_ok : t395.ok = true := Tree.ok_node (by decide +kernel) t393_ok t397_ok
noncomputable def t390 : Tree := .node t385 776318490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) (.var 1)) [0, 0, 0] (.rcyc [1, 0] [0, 1]) t395
theorem t390_ok : t390.ok = true := Tree.ok_node (by decide +kernel) t385_ok t395_ok
noncomputable def t400 : Tree := .node Tree.nil 1344201066 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t400_ok : t400.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t401 : Tree := .node t400 1344201114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t401_ok : t401.ok = true := Tree.ok_node (by decide +kernel) t400_ok rfl
noncomputable def t403 : Tree := .node Tree.nil 1346532890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t403_ok : t403.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t402 : Tree := .node t401 1345919514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 2))))) [] (.loop 30) t403
theorem t402_ok : t402.ok = true := Tree.ok_node (by decide +kernel) t401_ok t403_ok
noncomputable def t405 : Tree := .node Tree.nil 1347319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t405_ok : t405.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t406 : Tree := .node t405 1347906074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 1, 1] []) Tree.nil
theorem t406_ok : t406.ok = true := Tree.ok_node (by decide +kernel) t405_ok rfl
noncomputable def t408 : Tree := .node Tree.nil 1348105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t408_ok : t408.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t407 : Tree := .node t406 1348065818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 0] [0]) t408
theorem t407_ok : t407.ok = true := Tree.ok_node (by decide +kernel) t406_ok t408_ok
noncomputable def t404 : Tree := .node t402 1346877978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 1, 0] []) t407
theorem t404_ok : t404.ok = true := Tree.ok_node (by decide +kernel) t402_ok t407_ok
noncomputable def t410 : Tree := .node Tree.nil 1348313206 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t410_ok : t410.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t411 : Tree := .node t410 1348313450 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t411_ok : t411.ok = true := Tree.ok_node (by decide +kernel) t410_ok rfl
noncomputable def t413 : Tree := .node Tree.nil 1348772250 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t413_ok : t413.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t412 : Tree := .node t411 1348313498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0, 0, 1] (.loop 30) t413
theorem t412_ok : t412.ok = true := Tree.ok_node (by decide +kernel) t411_ok t413_ok
noncomputable def t415 : Tree := .node Tree.nil 1348892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t415_ok : t415.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t417 : Tree := .node Tree.nil 1348944698 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t417_ok : t417.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t416 : Tree := .node t415 1348896330 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t417
theorem t416_ok : t416.ok = true := Tree.ok_node (by decide +kernel) t415_ok t417_ok
noncomputable def t414 : Tree := .node t412 1348852250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] []) t416
theorem t414_ok : t414.ok = true := Tree.ok_node (by decide +kernel) t412_ok t416_ok
noncomputable def t409 : Tree := .node t404 1348311578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t414
theorem t409_ok : t409.ok = true := Tree.ok_node (by decide +kernel) t404_ok t414_ok
noncomputable def t399 : Tree := .node t390 1344200822 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t409
theorem t399_ok : t399.ok = true := Tree.ok_node (by decide +kernel) t390_ok t409_ok
noncomputable def t419 : Tree := .node Tree.nil 1348952426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t419_ok : t419.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t420 : Tree := .node t419 1348952474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t420_ok : t420.ok = true := Tree.ok_node (by decide +kernel) t419_ok rfl
noncomputable def t422 : Tree := .node Tree.nil 1349011098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t422_ok : t422.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t421 : Tree := .node t420 1348968858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 2)) (.var 0))))) [] (.loop 30) t422
theorem t421_ok : t421.ok = true := Tree.ok_node (by decide +kernel) t420_ok t422_ok
noncomputable def t424 : Tree := .node Tree.nil 1349016138 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t424_ok : t424.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t425 : Tree := .node t424 1349016890 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t425_ok : t425.ok = true := Tree.ok_node (by decide +kernel) t424_ok rfl
noncomputable def t427 : Tree := .node Tree.nil 1349678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t427_ok : t427.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t426 : Tree := .node t425 1349065242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t427
theorem t426_ok : t426.ok = true := Tree.ok_node (by decide +kernel) t425_ok t427_ok
noncomputable def t423 : Tree := .node t421 1349014170 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t426
theorem t423_ok : t423.ok = true := Tree.ok_node (by decide +kernel) t421_ok t426_ok
noncomputable def t429 : Tree := .node Tree.nil 1349738906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t429_ok : t429.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t430 : Tree := .node t429 1349755290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t430_ok : t430.ok = true := Tree.ok_node (by decide +kernel) t429_ok rfl
noncomputable def t432 : Tree := .node Tree.nil 1349911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t432_ok : t432.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t431 : Tree := .node t430 1349759130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t432
theorem t431_ok : t431.ok = true := Tree.ok_node (by decide +kernel) t430_ok t432_ok
noncomputable def t434 : Tree := .node Tree.nil 1349912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t434_ok : t434.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t436 : Tree := .node Tree.nil 1349915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t436_ok : t436.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t435 : Tree := .node t434 1349914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t436
theorem t435_ok : t435.ok = true := Tree.ok_node (by decide +kernel) t434_ok t436_ok
noncomputable def t433 : Tree := .node t431 1349912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 1] (.loop 30) t435
theorem t433_ok : t433.ok = true := Tree.ok_node (by decide +kernel) t431_ok t435_ok
noncomputable def t428 : Tree := .node t423 1349703194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t433
theorem t428_ok : t428.ok = true := Tree.ok_node (by decide +kernel) t423_ok t433_ok
noncomputable def t438 : Tree := .node Tree.nil 1349916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t438_ok : t438.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t439 : Tree := .node t438 1349916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t439_ok : t439.ok = true := Tree.ok_node (by decide +kernel) t438_ok rfl
noncomputable def t441 : Tree := .node Tree.nil 1349917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t441_ok : t441.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t440 : Tree := .node t439 1349916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t441
theorem t440_ok : t440.ok = true := Tree.ok_node (by decide +kernel) t439_ok t441_ok
noncomputable def t443 : Tree := .node Tree.nil 1351644698 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t443_ok : t443.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t444 : Tree := .node t443 1351707162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t444_ok : t444.ok = true := Tree.ok_node (by decide +kernel) t443_ok rfl
noncomputable def t446 : Tree := .node Tree.nil 1351721322 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t446_ok : t446.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t445 : Tree := .node t444 1351719450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t446
theorem t445_ok : t445.ok = true := Tree.ok_node (by decide +kernel) t444_ok t446_ok
noncomputable def t442 : Tree := .node t440 1349917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t445
theorem t442_ok : t442.ok = true := Tree.ok_node (by decide +kernel) t440_ok t445_ok
noncomputable def t448 : Tree := .node Tree.nil 1352210970 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t448_ok : t448.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t449 : Tree := .node t448 1358993946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t449_ok : t449.ok = true := Tree.ok_node (by decide +kernel) t448_ok rfl
noncomputable def t451 : Tree := .node Tree.nil 1359387162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t451_ok : t451.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t450 : Tree := .node t449 1359190554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2))))))) [] (.loop 30) t451
theorem t450_ok : t450.ok = true := Tree.ok_node (by decide +kernel) t449_ok t451_ok
noncomputable def t453 : Tree := .node Tree.nil 1359571482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t453_ok : t453.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t455 : Tree := .node Tree.nil 1359585398 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t455_ok : t455.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t454 : Tree := .node t453 1359583770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) t455
theorem t454_ok : t454.ok = true := Tree.ok_node (by decide +kernel) t453_ok t455_ok
noncomputable def t452 : Tree := .node t450 1359460890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) t454
theorem t452_ok : t452.ok = true := Tree.ok_node (by decide +kernel) t450_ok t454_ok
noncomputable def t447 : Tree := .node t442 1351721370 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t452
theorem t447_ok : t447.ok = true := Tree.ok_node (by decide +kernel) t442_ok t452_ok
noncomputable def t437 : Tree := .node t428 1349915546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t447
theorem t437_ok : t437.ok = true := Tree.ok_node (by decide +kernel) t428_ok t447_ok
noncomputable def t418 : Tree := .node t399 1348952182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t437
theorem t418_ok : t418.ok = true := Tree.ok_node (by decide +kernel) t399_ok t437_ok
noncomputable def t380 : Tree := .node t342 747215386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.var 0)) [] (.loop 30) t418
theorem t380_ok : t380.ok = true := Tree.ok_node (by decide +kernel) t342_ok t418_ok
noncomputable def t457 : Tree := .node Tree.nil 1359585690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t457_ok : t457.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t458 : Tree := .node t457 1360112154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t458_ok : t458.ok = true := Tree.ok_node (by decide +kernel) t457_ok rfl
noncomputable def t460 : Tree := .node Tree.nil 1360173594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t460_ok : t460.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t459 : Tree := .node t458 1360161306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) t460
theorem t459_ok : t459.ok = true := Tree.ok_node (by decide +kernel) t458_ok t460_ok
noncomputable def t462 : Tree := .node Tree.nil 1360452122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t462_ok : t462.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t463 : Tree := .node t462 1360484890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t463_ok : t463.ok = true := Tree.ok_node (by decide +kernel) t462_ok rfl
noncomputable def t465 : Tree := .node Tree.nil 1360648730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t465_ok : t465.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t464 : Tree := .node t463 1360488986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1))))))) [] (.loop 30) t465
theorem t464_ok : t464.ok = true := Tree.ok_node (by decide +kernel) t463_ok t465_ok
noncomputable def t461 : Tree := .node t459 1360443930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))))) [0, 0, 0] (.rcyc [0, 1] [0]) t464
theorem t461_ok : t461.ok = true := Tree.ok_node (by decide +kernel) t459_ok t464_ok
noncomputable def t467 : Tree := .node Tree.nil 1360677402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t467_ok : t467.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t468 : Tree := .node t467 1360692378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t468_ok : t468.ok = true := Tree.ok_node (by decide +kernel) t467_ok rfl
noncomputable def t470 : Tree := .node Tree.nil 1360692810 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t470_ok : t470.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t469 : Tree := .node t468 1360692522 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t470
theorem t469_ok : t469.ok = true := Tree.ok_node (by decide +kernel) t468_ok t470_ok
noncomputable def t472 : Tree := .node Tree.nil 1360741274 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t472_ok : t472.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t474 : Tree := .node Tree.nil 1360845338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.ref 0))))] 0) Tree.nil
theorem t474_ok : t474.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t473 : Tree := .node t472 1360763418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 2) (.var 0)))))) [] (.loop 30) t474
theorem t473_ok : t473.ok = true := Tree.ok_node (by decide +kernel) t472_ok t474_ok
noncomputable def t471 : Tree := .node t469 1360741078 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0, 1] (.sloop 1 16) t473
theorem t471_ok : t471.ok = true := Tree.ok_node (by decide +kernel) t469_ok t473_ok
noncomputable def t466 : Tree := .node t461 1360665114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t471
theorem t466_ok : t466.ok = true := Tree.ok_node (by decide +kernel) t461_ok t471_ok
noncomputable def t476 : Tree := .node Tree.nil 1360872150 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [0, 1] (.loop 30) Tree.nil
theorem t476_ok : t476.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t477 : Tree := .node t476 1360872346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t477_ok : t477.ok = true := Tree.ok_node (by decide +kernel) t476_ok rfl
noncomputable def t479 : Tree := .node Tree.nil 1360896118 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t479_ok : t479.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t478 : Tree := .node t477 1360894490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t479
theorem t478_ok : t478.ok = true := Tree.ok_node (by decide +kernel) t477_ok t479_ok
noncomputable def t481 : Tree := .node Tree.nil 1360896410 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t481_ok : t481.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t482 : Tree := .node t481 1360947738 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t482_ok : t482.ok = true := Tree.ok_node (by decide +kernel) t481_ok rfl
noncomputable def t484 : Tree := .node Tree.nil 1361340954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t484_ok : t484.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t483 : Tree := .node t482 1360960026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 2)))))) [] (.loop 30) t484
theorem t483_ok : t483.ok = true := Tree.ok_node (by decide +kernel) t482_ok t484_ok
noncomputable def t480 : Tree := .node t478 1360896362 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t483
theorem t480_ok : t480.ok = true := Tree.ok_node (by decide +kernel) t478_ok t483_ok
noncomputable def t486 : Tree := .node Tree.nil 1361478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t486_ok : t486.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t487 : Tree := .node t486 1361648154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t487_ok : t487.ok = true := Tree.ok_node (by decide +kernel) t486_ok rfl
noncomputable def t489 : Tree := .node Tree.nil 1362313942 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t489_ok : t489.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t488 : Tree := .node t487 1362286106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [0] (.rcyc [0, 0, 1] [0]) t489
theorem t488_ok : t488.ok = true := Tree.ok_node (by decide +kernel) t487_ok t489_ok
noncomputable def t491 : Tree := .node Tree.nil 1362336282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t491_ok : t491.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t493 : Tree := .node Tree.nil 1362729498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t493_ok : t493.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t492 : Tree := .node t491 1362717210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 2))))) [] (.loop 30) t493
theorem t492_ok : t492.ok = true := Tree.ok_node (by decide +kernel) t491_ok t493_ok
noncomputable def t490 : Tree := .node t488 1362314138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t492
theorem t490_ok : t490.ok = true := Tree.ok_node (by decide +kernel) t488_ok t492_ok
noncomputable def t485 : Tree := .node t480 1361353242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0))))) [] (.loop 30) t490
theorem t485_ok : t485.ok = true := Tree.ok_node (by decide +kernel) t480_ok t490_ok
noncomputable def t475 : Tree := .node t466 1360849434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1)))))) [] (.loop 30) t485
theorem t475_ok : t475.ok = true := Tree.ok_node (by decide +kernel) t466_ok t485_ok
noncomputable def t495 : Tree := .node Tree.nil 1362731370 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0, 0] (.spine 2 30) Tree.nil
theorem t495_ok : t495.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t496 : Tree := .node t495 1362731418 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0] (.spine 1 30) Tree.nil
theorem t496_ok : t496.ok = true := Tree.ok_node (by decide +kernel) t495_ok rfl
noncomputable def t498 : Tree := .node Tree.nil 1363307034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t498_ok : t498.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t497 : Tree := .node t496 1363257882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t498
theorem t497_ok : t497.ok = true := Tree.ok_node (by decide +kernel) t496_ok t498_ok
noncomputable def t500 : Tree := .node Tree.nil 1363596826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [0] .open1 Tree.nil
theorem t500_ok : t500.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t501 : Tree := .node t500 1363629594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 1] (.rcyc [0, 1, 0, 0] [0]) Tree.nil
theorem t501_ok : t501.ok = true := Tree.ok_node (by decide +kernel) t500_ok rfl
noncomputable def t503 : Tree := .node Tree.nil 1363990042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t503_ok : t503.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t502 : Tree := .node t501 1363634714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t503
theorem t502_ok : t502.ok = true := Tree.ok_node (by decide +kernel) t501_ok t503_ok
noncomputable def t499 : Tree := .node t497 1363319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.loop 30) t502
theorem t499_ok : t499.ok = true := Tree.ok_node (by decide +kernel) t497_ok t502_ok
noncomputable def t505 : Tree := .node Tree.nil 1364017878 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0, 1] (.sloop 1 16) Tree.nil
theorem t505_ok : t505.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t506 : Tree := .node t505 1364018074 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t506_ok : t506.ok = true := Tree.ok_node (by decide +kernel) t505_ok rfl
noncomputable def t508 : Tree := .node Tree.nil 1364093466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t508_ok : t508.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t507 : Tree := .node t506 1364040218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 1)))))) [] (.loop 30) t508
theorem t507_ok : t507.ok = true := Tree.ok_node (by decide +kernel) t506_ok t508_ok
noncomputable def t510 : Tree := .node Tree.nil 1364634138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t510_ok : t510.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t512 : Tree := .node Tree.nil 1364879898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t512_ok : t512.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t511 : Tree := .node t510 1364830746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t512
theorem t511_ok : t511.ok = true := Tree.ok_node (by decide +kernel) t510_ok t512_ok
noncomputable def t509 : Tree := .node t507 1364105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 2)))))) [] (.loop 30) t511
theorem t509_ok : t509.ok = true := Tree.ok_node (by decide +kernel) t507_ok t511_ok
noncomputable def t504 : Tree := .node t499 1364015642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.lam (.var 1)))))) [0] .open2 t509
theorem t504_ok : t504.ok = true := Tree.ok_node (by decide +kernel) t499_ok t509_ok
noncomputable def t514 : Tree := .node Tree.nil 1364893814 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t514_ok : t514.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t515 : Tree := .node t514 1364894058 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t515_ok : t515.ok = true := Tree.ok_node (by decide +kernel) t514_ok rfl
noncomputable def t517 : Tree := .node Tree.nil 1365518874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t517_ok : t517.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t516 : Tree := .node t515 1364894106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t517
theorem t516_ok : t516.ok = true := Tree.ok_node (by decide +kernel) t515_ok t517_ok
noncomputable def t519 : Tree := .node Tree.nil 1365617178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t519_ok : t519.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t520 : Tree := .node t519 1365666330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t520_ok : t520.ok = true := Tree.ok_node (by decide +kernel) t519_ok rfl
noncomputable def t522 : Tree := .node Tree.nil 1365680246 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t522_ok : t522.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t521 : Tree := .node t520 1365678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t522
theorem t521_ok : t521.ok = true := Tree.ok_node (by decide +kernel) t520_ok t522_ok
noncomputable def t518 : Tree := .node t516 1365562906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0, 0] [0]) t521
theorem t518_ok : t518.ok = true := Tree.ok_node (by decide +kernel) t516_ok t521_ok
noncomputable def t524 : Tree := .node Tree.nil 1365680538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t524_ok : t524.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t525 : Tree := .node t524 1365684378 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t525_ok : t525.ok = true := Tree.ok_node (by decide +kernel) t524_ok rfl
noncomputable def t527 : Tree := .node Tree.nil 1365849626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t527_ok : t527.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t526 : Tree := .node t525 1365838362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t527
theorem t526_ok : t526.ok = true := Tree.ok_node (by decide +kernel) t525_ok t527_ok
noncomputable def t529 : Tree := .node Tree.nil 1365862938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t529_ok : t529.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t531 : Tree := .node Tree.nil 1365876854 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t531_ok : t531.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t530 : Tree := .node t529 1365875226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t531
theorem t530_ok : t530.ok = true := Tree.ok_node (by decide +kernel) t529_ok t531_ok
noncomputable def t528 : Tree := .node t526 1365850650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] [0]) t530
theorem t528_ok : t528.ok = true := Tree.ok_node (by decide +kernel) t526_ok t530_ok
noncomputable def t523 : Tree := .node t518 1365680490 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.spine 1 30) t528
theorem t523_ok : t523.ok = true := Tree.ok_node (by decide +kernel) t518_ok t528_ok
noncomputable def t513 : Tree := .node t504 1364892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t523
theorem t513_ok : t513.ok = true := Tree.ok_node (by decide +kernel) t504_ok t523_ok
noncomputable def t494 : Tree := .node t475 1362731126 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0, 0] (.loop 30) t513
theorem t494_ok : t494.ok = true := Tree.ok_node (by decide +kernel) t475_ok t513_ok
noncomputable def t533 : Tree := .node Tree.nil 1365877146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t533_ok : t533.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t534 : Tree := .node t533 1365889178 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [0, 0, 0, 1, 0] [0]) Tree.nil
theorem t534_ok : t534.ok = true := Tree.ok_node (by decide +kernel) t533_ok rfl
noncomputable def t536 : Tree := .node Tree.nil 1365902810 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t536_ok : t536.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t535 : Tree := .node t534 1365901806 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.loop 30) t536
theorem t535_ok : t535.ok = true := Tree.ok_node (by decide +kernel) t534_ok t536_ok
noncomputable def t538 : Tree := .node Tree.nil 1365905562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t538_ok : t538.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t539 : Tree := .node t538 1365905882 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t539_ok : t539.ok = true := Tree.ok_node (by decide +kernel) t538_ok rfl
noncomputable def t541 : Tree := .node Tree.nil 1365906858 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t541_ok : t541.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t540 : Tree := .node t539 1365906330 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t541
theorem t540_ok : t540.ok = true := Tree.ok_node (by decide +kernel) t539_ok t541_ok
noncomputable def t537 : Tree := .node t535 1365902966 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t540
theorem t537_ok : t537.ok = true := Tree.ok_node (by decide +kernel) t535_ok t540_ok
noncomputable def t543 : Tree := .node Tree.nil 1365907098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t543_ok : t543.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t544 : Tree := .node t543 1365907818 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t544_ok : t544.ok = true := Tree.ok_node (by decide +kernel) t543_ok rfl
noncomputable def t546 : Tree := .node Tree.nil 1365969114 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t546_ok : t546.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t545 : Tree := .node t544 1365907866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t546
theorem t545_ok : t545.ok = true := Tree.ok_node (by decide +kernel) t544_ok t546_ok
noncomputable def t548 : Tree := .node Tree.nil 1365969306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t548_ok : t548.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t550 : Tree := .node Tree.nil 1366610074 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t550_ok : t550.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t549 : Tree := .node t548 1366596122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 1))))) [] (.sloop 1 16) t550
theorem t549_ok : t549.ok = true := Tree.ok_node (by decide +kernel) t548_ok t550_ok
noncomputable def t547 : Tree := .node t545 1365969130 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [0, 1] [0]) t549
theorem t547_ok : t547.ok = true := Tree.ok_node (by decide +kernel) t545_ok t549_ok
noncomputable def t542 : Tree := .node t537 1365907050 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) t547
theorem t542_ok : t542.ok = true := Tree.ok_node (by decide +kernel) t537_ok t547_ok
noncomputable def t552 : Tree := .node Tree.nil 1368431130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t552_ok : t552.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t553 : Tree := .node t552 1368445082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t553_ok : t553.ok = true := Tree.ok_node (by decide +kernel) t552_ok rfl
noncomputable def t555 : Tree := .node Tree.nil 1368605398 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t555_ok : t555.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t554 : Tree := .node t553 1368513050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [] (.loop 30) t555
theorem t554_ok : t554.ok = true := Tree.ok_node (by decide +kernel) t553_ok t555_ok
noncomputable def t557 : Tree := .node Tree.nil 1368627738 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 2))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t557_ok : t557.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t558 : Tree := .node t557 1368762906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t558_ok : t558.ok = true := Tree.ok_node (by decide +kernel) t557_ok rfl
noncomputable def t560 : Tree := .node Tree.nil 1368824346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t560_ok : t560.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t559 : Tree := .node t558 1368812058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [] (.loop 30) t560
theorem t559_ok : t559.ok = true := Tree.ok_node (by decide +kernel) t558_ok t560_ok
noncomputable def t556 : Tree := .node t554 1368605594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t559
theorem t556_ok : t556.ok = true := Tree.ok_node (by decide +kernel) t554_ok t559_ok
noncomputable def t562 : Tree := .node Tree.nil 1368826218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t562_ok : t562.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t563 : Tree := .node t562 1368826266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t563_ok : t563.ok = true := Tree.ok_node (by decide +kernel) t562_ok rfl
noncomputable def t565 : Tree := .node Tree.nil 1368871066 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t565_ok : t565.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t564 : Tree := .node t563 1368838298 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0)))) [] (.loop 30) t565
theorem t564_ok : t564.ok = true := Tree.ok_node (by decide +kernel) t563_ok t565_ok
noncomputable def t567 : Tree := .node Tree.nil 1369008666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t567_ok : t567.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t569 : Tree := .node Tree.nil 1369022582 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t569_ok : t569.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t568 : Tree := .node t567 1369020954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t569
theorem t568_ok : t568.ok = true := Tree.ok_node (by decide +kernel) t567_ok t569_ok
noncomputable def t566 : Tree := .node t564 1368984090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) t568
theorem t566_ok : t566.ok = true := Tree.ok_node (by decide +kernel) t564_ok t568_ok
noncomputable def t561 : Tree := .node t556 1368825974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.loop 30) t566
theorem t561_ok : t561.ok = true := Tree.ok_node (by decide +kernel) t556_ok t566_ok
noncomputable def t551 : Tree := .node t542 1368418842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) t561
theorem t551_ok : t551.ok = true := Tree.ok_node (by decide +kernel) t542_ok t561_ok
noncomputable def t571 : Tree := .node Tree.nil 1369022874 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t571_ok : t571.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t572 : Tree := .node t571 1369034906 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t572_ok : t572.ok = true := Tree.ok_node (by decide +kernel) t571_ok rfl
noncomputable def t574 : Tree := .node Tree.nil 1369048538 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t574_ok : t574.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t573 : Tree := .node t572 1369047534 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.loop 30) t574
theorem t573_ok : t573.ok = true := Tree.ok_node (by decide +kernel) t572_ok t574_ok
noncomputable def t576 : Tree := .node Tree.nil 1369051290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t576_ok : t576.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t577 : Tree := .node t576 1369051610 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t577_ok : t577.ok = true := Tree.ok_node (by decide +kernel) t576_ok rfl
noncomputable def t579 : Tree := .node Tree.nil 1369052374 (.app (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t579_ok : t579.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t578 : Tree := .node t577 1369052058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t579
theorem t578_ok : t578.ok = true := Tree.ok_node (by decide +kernel) t577_ok t579_ok
noncomputable def t575 : Tree := .node t573 1369048694 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t578
theorem t575_ok : t575.ok = true := Tree.ok_node (by decide +kernel) t573_ok t578_ok
noncomputable def t581 : Tree := .node Tree.nil 1369052778 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t581_ok : t581.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t582 : Tree := .node t581 1369052826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t582_ok : t582.ok = true := Tree.ok_node (by decide +kernel) t581_ok rfl
noncomputable def t584 : Tree := .node Tree.nil 1369053594 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t584_ok : t584.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t583 : Tree := .node t582 1369053546 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t584
theorem t583_ok : t583.ok = true := Tree.ok_node (by decide +kernel) t582_ok t584_ok
noncomputable def t586 : Tree := .node Tree.nil 1369244278 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t586_ok : t586.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t588 : Tree := .node Tree.nil 1369246874 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t588_ok : t588.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t587 : Tree := .node t586 1369246314 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) t588
theorem t587_ok : t587.ok = true := Tree.ok_node (by decide +kernel) t586_ok t588_ok
noncomputable def t585 : Tree := .node t583 1369054362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t587
theorem t585_ok : t585.ok = true := Tree.ok_node (by decide +kernel) t583_ok t587_ok
noncomputable def t580 : Tree := .node t575 1369052586 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 4 30) t585
theorem t580_ok : t580.ok = true := Tree.ok_node (by decide +kernel) t575_ok t585_ok
noncomputable def t590 : Tree := .node Tree.nil 1369461686 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t590_ok : t590.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t591 : Tree := .node t590 1369469558 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t591_ok : t591.ok = true := Tree.ok_node (by decide +kernel) t590_ok rfl
noncomputable def t593 : Tree := .node Tree.nil 1369506714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t593_ok : t593.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t592 : Tree := .node t591 1369505946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t593
theorem t592_ok : t592.ok = true := Tree.ok_node (by decide +kernel) t591_ok t593_ok
noncomputable def t595 : Tree := .node Tree.nil 1369507770 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t595_ok : t595.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t596 : Tree := .node t595 1369508202 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t596_ok : t596.ok = true := Tree.ok_node (by decide +kernel) t595_ok rfl
noncomputable def t598 : Tree := .node Tree.nil 1369510554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t598_ok : t598.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t597 : Tree := .node t596 1369508250 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t598
theorem t597_ok : t597.ok = true := Tree.ok_node (by decide +kernel) t596_ok t598_ok
noncomputable def t594 : Tree := .node t592 1369507482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t597
theorem t594_ok : t594.ok = true := Tree.ok_node (by decide +kernel) t592_ok t597_ok
noncomputable def t600 : Tree := .node Tree.nil 1369511770 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t600_ok : t600.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t601 : Tree := .node t600 1369511786 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t601_ok : t601.ok = true := Tree.ok_node (by decide +kernel) t600_ok rfl
noncomputable def t603 : Tree := .node Tree.nil 1369513178 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t603_ok : t603.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t602 : Tree := .node t601 1369512410 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t603
theorem t602_ok : t602.ok = true := Tree.ok_node (by decide +kernel) t601_ok t603_ok
noncomputable def t605 : Tree := .node Tree.nil 1369513370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t605_ok : t605.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t607 : Tree := .node Tree.nil 1369518806 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t607_ok : t607.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t606 : Tree := .node t605 1369515162 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t607
theorem t606_ok : t606.ok = true := Tree.ok_node (by decide +kernel) t605_ok t607_ok
noncomputable def t604 : Tree := .node t602 1369513194 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t606
theorem t604_ok : t604.ok = true := Tree.ok_node (by decide +kernel) t602_ok t606_ok
noncomputable def t599 : Tree := .node t594 1369511642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t604
theorem t599_ok : t599.ok = true := Tree.ok_node (by decide +kernel) t594_ok t604_ok
noncomputable def t589 : Tree := .node t580 1369460342 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t599
theorem t589_ok : t589.ok = true := Tree.ok_node (by decide +kernel) t580_ok t599_ok
noncomputable def t570 : Tree := .node t551 1369022826 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t589
theorem t570_ok : t570.ok = true := Tree.ok_node (by decide +kernel) t551_ok t589_ok
noncomputable def t532 : Tree := .node t494 1365877098 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t570
theorem t532_ok : t532.ok = true := Tree.ok_node (by decide +kernel) t494_ok t570_ok
noncomputable def t456 : Tree := .node t380 1359585642 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.spine 2 30) t532
theorem t456_ok : t456.ok = true := Tree.ok_node (by decide +kernel) t380_ok t532_ok
noncomputable def t304 : Tree := .node t152 682948122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 2)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) t456
theorem t304_ok : t304.ok = true := Tree.ok_node (by decide +kernel) t152_ok t456_ok
noncomputable def t609 : Tree := .node Tree.nil 1369520490 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t609_ok : t609.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t610 : Tree := .node t609 1369520538 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 2)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t610_ok : t610.ok = true := Tree.ok_node (by decide +kernel) t609_ok rfl
noncomputable def t612 : Tree := .node Tree.nil 1369522794 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t612_ok : t612.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t611 : Tree := .node t610 1369522602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t612
theorem t611_ok : t611.ok = true := Tree.ok_node (by decide +kernel) t610_ok t612_ok
noncomputable def t614 : Tree := .node Tree.nil 1369524074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t614_ok : t614.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t615 : Tree := .node t614 1369525462 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t615_ok : t615.ok = true := Tree.ok_node (by decide +kernel) t614_ok rfl
noncomputable def t617 : Tree := .node Tree.nil 1369525866 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t617_ok : t617.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t616 : Tree := .node t615 1369525658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t617
theorem t616_ok : t616.ok = true := Tree.ok_node (by decide +kernel) t615_ok t617_ok
noncomputable def t613 : Tree := .node t611 1369522842 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t616
theorem t613_ok : t613.ok = true := Tree.ok_node (by decide +kernel) t611_ok t616_ok
noncomputable def t619 : Tree := .node Tree.nil 1369527126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t619_ok : t619.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t620 : Tree := .node t619 1369527978 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t620_ok : t620.ok = true := Tree.ok_node (by decide +kernel) t619_ok rfl
noncomputable def t622 : Tree := .node Tree.nil 1369528938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t622_ok : t622.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t621 : Tree := .node t620 1369528746 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t622
theorem t621_ok : t621.ok = true := Tree.ok_node (by decide +kernel) t620_ok t622_ok
noncomputable def t624 : Tree := .node Tree.nil 1369531434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t624_ok : t624.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t626 : Tree := .node Tree.nil 1369531818 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t626_ok : t626.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t625 : Tree := .node t624 1369531606 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t626
theorem t625_ok : t625.ok = true := Tree.ok_node (by decide +kernel) t624_ok t626_ok
noncomputable def t623 : Tree := .node t621 1369528986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t625
theorem t623_ok : t623.ok = true := Tree.ok_node (by decide +kernel) t621_ok t625_ok
noncomputable def t618 : Tree := .node t613 1369525914 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t623
theorem t618_ok : t618.ok = true := Tree.ok_node (by decide +kernel) t613_ok t623_ok
noncomputable def t628 : Tree := .node Tree.nil 1369532058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t628_ok : t628.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t629 : Tree := .node t628 1369532682 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t629_ok : t629.ok = true := Tree.ok_node (by decide +kernel) t628_ok rfl
noncomputable def t631 : Tree := .node Tree.nil 1369532730 (.app (.lam (.app (.app (.var 0) (.lam (.var 2))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t631_ok : t631.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t630 : Tree := .node t629 1369532726 (.app (.lam (.app (.app (.var 1) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t631
theorem t630_ok : t630.ok = true := Tree.ok_node (by decide +kernel) t629_ok t631_ok
noncomputable def t633 : Tree := .node Tree.nil 1369532826 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t633_ok : t633.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t634 : Tree := .node t633 1369542762 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t634_ok : t634.ok = true := Tree.ok_node (by decide +kernel) t633_ok rfl
noncomputable def t636 : Tree := .node Tree.nil 1369543130 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t636_ok : t636.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t635 : Tree := .node t634 1369542810 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t636
theorem t635_ok : t635.ok = true := Tree.ok_node (by decide +kernel) t634_ok t636_ok
noncomputable def t632 : Tree := .node t630 1369532778 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t635
theorem t632_ok : t632.ok = true := Tree.ok_node (by decide +kernel) t630_ok t635_ok
noncomputable def t638 : Tree := .node Tree.nil 1369544106 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t638_ok : t638.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t639 : Tree := .node t638 1369544298 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t639_ok : t639.ok = true := Tree.ok_node (by decide +kernel) t638_ok rfl
noncomputable def t641 : Tree := .node Tree.nil 1369544970 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t641_ok : t641.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t640 : Tree := .node t639 1369544346 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t641
theorem t640_ok : t640.ok = true := Tree.ok_node (by decide +kernel) t639_ok t641_ok
noncomputable def t643 : Tree := .node Tree.nil 1369545114 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t643_ok : t643.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t645 : Tree := .node Tree.nil 1369557610 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t645_ok : t645.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t644 : Tree := .node t643 1369557402 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t645
theorem t644_ok : t644.ok = true := Tree.ok_node (by decide +kernel) t643_ok t645_ok
noncomputable def t642 : Tree := .node t640 1369545066 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t644
theorem t642_ok : t642.ok = true := Tree.ok_node (by decide +kernel) t640_ok t644_ok
noncomputable def t637 : Tree := .node t632 1369543578 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 2))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t642
theorem t637_ok : t637.ok = true := Tree.ok_node (by decide +kernel) t632_ok t642_ok
noncomputable def t627 : Tree := .node t618 1369532010 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t637
theorem t627_ok : t627.ok = true := Tree.ok_node (by decide +kernel) t618_ok t637_ok
noncomputable def t647 : Tree := .node Tree.nil 1369709082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t647_ok : t647.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t648 : Tree := .node t647 1372117530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 1)))) [] (.sloop 1 16) Tree.nil
theorem t648_ok : t648.ok = true := Tree.ok_node (by decide +kernel) t647_ok rfl
noncomputable def t650 : Tree := .node Tree.nil 1372166682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t650_ok : t650.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t649 : Tree := .node t648 1372121626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 1)))) [] (.loop 30) t650
theorem t649_ok : t649.ok = true := Tree.ok_node (by decide +kernel) t648_ok t650_ok
noncomputable def t652 : Tree := .node Tree.nil 1372377242 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t652_ok : t652.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t653 : Tree := .node t652 1372391642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t653_ok : t653.ok = true := Tree.ok_node (by decide +kernel) t652_ok rfl
noncomputable def t655 : Tree := .node Tree.nil 1372391834 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t655_ok : t655.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t654 : Tree := .node t653 1372391658 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) t655
theorem t654_ok : t654.ok = true := Tree.ok_node (by decide +kernel) t653_ok t655_ok
noncomputable def t651 : Tree := .node t649 1372363290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) t654
theorem t651_ok : t651.ok = true := Tree.ok_node (by decide +kernel) t649_ok t654_ok
noncomputable def t657 : Tree := .node Tree.nil 1380215322 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t657_ok : t657.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t658 : Tree := .node t657 1380227610 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t658_ok : t658.ok = true := Tree.ok_node (by decide +kernel) t657_ok rfl
noncomputable def t660 : Tree := .node Tree.nil 1380522522 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t660_ok : t660.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t659 : Tree := .node t658 1380353178 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t660
theorem t659_ok : t659.ok = true := Tree.ok_node (by decide +kernel) t658_ok t660_ok
noncomputable def t662 : Tree := .node Tree.nil 1394842138 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t662_ok : t662.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t664 : Tree := .node Tree.nil 1411979802 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t664_ok : t664.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t663 : Tree := .node t662 1410996762 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t664
theorem t663_ok : t663.ok = true := Tree.ok_node (by decide +kernel) t662_ok t664_ok
noncomputable def t661 : Tree := .node t659 1394791962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.var 1))) [0, 0, 0] (.rcyc [1, 0] [0]) t663
theorem t661_ok : t661.ok = true := Tree.ok_node (by decide +kernel) t659_ok t663_ok
noncomputable def t656 : Tree := .node t651 1373182490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.var 1)))) [] (.loop 30) t661
theorem t656_ok : t656.ok = true := Tree.ok_node (by decide +kernel) t651_ok t661_ok
noncomputable def t666 : Tree := .node Tree.nil 1449728538 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.app (.var 0) (.var 0)) (.var 0))) [] (.loop 30) Tree.nil
theorem t666_ok : t666.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t667 : Tree := .node t666 1452307994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t667_ok : t667.ok = true := Tree.ok_node (by decide +kernel) t666_ok rfl
noncomputable def t669 : Tree := .node Tree.nil 1452382746 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.app (.var 0) (.var 0))) [] (.spine 1 30) Tree.nil
theorem t669_ok : t669.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t668 : Tree := .node t667 1452370458 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.app (.var 0) (.var 0))) [] (.loop 30) t669
theorem t668_ok : t668.ok = true := Tree.ok_node (by decide +kernel) t667_ok t669_ok
noncomputable def t671 : Tree := .node Tree.nil 1452384666 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t671_ok : t671.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t672 : Tree := .node t671 1452874266 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t672_ok : t672.ok = true := Tree.ok_node (by decide +kernel) t671_ok rfl
noncomputable def t674 : Tree := .node Tree.nil 1493555738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t674_ok : t674.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t673 : Tree := .node t672 1493298714 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) (.var 0)) [] (.loop 30) t674
theorem t673_ok : t673.ok = true := Tree.ok_node (by decide +kernel) t672_ok t674_ok
noncomputable def t670 : Tree := .node t668 1452384618 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) t673
theorem t670_ok : t670.ok = true := Tree.ok_node (by decide +kernel) t668_ok t673_ok
noncomputable def t676 : Tree := .node Tree.nil 1493655670 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t676_ok : t676.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t677 : Tree := .node t676 1493655914 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t677_ok : t677.ok = true := Tree.ok_node (by decide +kernel) t676_ok rfl
noncomputable def t679 : Tree := .node Tree.nil 1493768730 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t679_ok : t679.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t678 : Tree := .node t677 1493655962 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t679
theorem t678_ok : t678.ok = true := Tree.ok_node (by decide +kernel) t677_ok t679_ok
noncomputable def t681 : Tree := .node Tree.nil 1494342170 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t681_ok : t681.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t683 : Tree := .node Tree.nil 1494592026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t683_ok : t683.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t682 : Tree := .node t681 1494456858 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) (.var 0)) [] (.spine 1 30) t683
theorem t682_ok : t682.ok = true := Tree.ok_node (by decide +kernel) t681_ok t683_ok
noncomputable def t680 : Tree := .node t678 1494260250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.var 0)) [] (.loop 30) t682
theorem t680_ok : t680.ok = true := Tree.ok_node (by decide +kernel) t678_ok t682_ok
noncomputable def t675 : Tree := .node t670 1493595674 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.var 0)) [] (.loop 30) t680
theorem t675_ok : t675.ok = true := Tree.ok_node (by decide +kernel) t670_ok t680_ok
noncomputable def t665 : Tree := .node t656 1437145626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.app (.var 0) (.var 0)))) [] (.loop 30) t675
theorem t665_ok : t665.ok = true := Tree.ok_node (by decide +kernel) t656_ok t675_ok
noncomputable def t646 : Tree := .node t627 1369558170 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t665
theorem t646_ok : t646.ok = true := Tree.ok_node (by decide +kernel) t627_ok t665_ok
noncomputable def t685 : Tree := .node Tree.nil 1494653466 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t685_ok : t685.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t686 : Tree := .node t685 1494655094 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t686_ok : t686.ok = true := Tree.ok_node (by decide +kernel) t685_ok rfl
noncomputable def t688 : Tree := .node Tree.nil 1494655386 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [0] (.spine 2 30) Tree.nil
theorem t688_ok : t688.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t687 : Tree := .node t686 1494655338 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) t688
theorem t687_ok : t687.ok = true := Tree.ok_node (by decide +kernel) t686_ok t688_ok
noncomputable def t690 : Tree := .node Tree.nil 1494850074 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t690_ok : t690.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t691 : Tree := .node t690 1494851702 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t691_ok : t691.ok = true := Tree.ok_node (by decide +kernel) t690_ok rfl
noncomputable def t693 : Tree := .node Tree.nil 1494851994 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t693_ok : t693.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t692 : Tree := .node t691 1494851946 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [0, 0] (.spine 3 30) t693
theorem t692_ok : t692.ok = true := Tree.ok_node (by decide +kernel) t691_ok t693_ok
noncomputable def t689 : Tree := .node t687 1494837786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.var 0)) [] (.loop 30) t692
theorem t689_ok : t689.ok = true := Tree.ok_node (by decide +kernel) t687_ok t692_ok
noncomputable def t695 : Tree := .node Tree.nil 1494880410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t695_ok : t695.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t696 : Tree := .node t695 1494880730 (.app (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t696_ok : t696.ok = true := Tree.ok_node (by decide +kernel) t695_ok rfl
noncomputable def t698 : Tree := .node Tree.nil 1494881898 (.app (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t698_ok : t698.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t697 : Tree := .node t696 1494881706 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t698
theorem t697_ok : t697.ok = true := Tree.ok_node (by decide +kernel) t696_ok t698_ok
noncomputable def t700 : Tree := .node Tree.nil 1494882666 (.app (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t700_ok : t700.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t702 : Tree := .node Tree.nil 1500060186 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) (.var 0)) [] (.loop 30) Tree.nil
theorem t702_ok : t702.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t701 : Tree := .node t700 1494882714 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t702
theorem t701_ok : t701.ok = true := Tree.ok_node (by decide +kernel) t700_ok t702_ok
noncomputable def t699 : Tree := .node t697 1494881946 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t701
theorem t699_ok : t699.ok = true := Tree.ok_node (by decide +kernel) t697_ok t701_ok
noncomputable def t694 : Tree := .node t689 1494864026 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) (.var 0)) [] (.loop 30) t699
theorem t694_ok : t694.ok = true := Tree.ok_node (by decide +kernel) t689_ok t699_ok
noncomputable def t704 : Tree := .node Tree.nil 1502702106 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t704_ok : t704.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t705 : Tree := .node t704 1502714394 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t705_ok : t705.ok = true := Tree.ok_node (by decide +kernel) t704_ok rfl
noncomputable def t707 : Tree := .node Tree.nil 1502716314 (.app (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t707_ok : t707.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t706 : Tree := .node t705 1502716266 (.app (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t707
theorem t706_ok : t706.ok = true := Tree.ok_node (by decide +kernel) t705_ok t707_ok
noncomputable def t709 : Tree := .node Tree.nil 2685999642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t709_ok : t709.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t710 : Tree := .node t709 2687464986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 1) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t710_ok : t710.ok = true := Tree.ok_node (by decide +kernel) t709_ok rfl
noncomputable def t712 : Tree := .node Tree.nil 2688402134 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [0, 1] (.loop 30) Tree.nil
theorem t712_ok : t712.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t711 : Tree := .node t710 2688151066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 1)))))) [] (.loop 30) t712
theorem t711_ok : t711.ok = true := Tree.ok_node (by decide +kernel) t710_ok t712_ok
noncomputable def t708 : Tree := .node t706 1503205914 (.app (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) (.var 0)) [] (.loop 30) t711
theorem t708_ok : t708.ok = true := Tree.ok_node (by decide +kernel) t706_ok t711_ok
noncomputable def t714 : Tree := .node Tree.nil 2692291098 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 3))))) [] (.loop 30) Tree.nil
theorem t714_ok : t714.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t715 : Tree := .node t714 2692986394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t715_ok : t715.ok = true := Tree.ok_node (by decide +kernel) t714_ok rfl
noncomputable def t717 : Tree := .node Tree.nil 2693486106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t717_ok : t717.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t716 : Tree := .node t715 2693166618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 1))))))) [] (.loop 30) t717
theorem t716_ok : t716.ok = true := Tree.ok_node (by decide +kernel) t715_ok t717_ok
noncomputable def t719 : Tree := .node Tree.nil 2693619830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t719_ok : t719.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t721 : Tree := .node Tree.nil 2693620122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t721_ok : t721.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t720 : Tree := .node t719 2693620074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t721
theorem t720_ok : t720.ok = true := Tree.ok_node (by decide +kernel) t719_ok t721_ok
noncomputable def t718 : Tree := .node t716 2693584410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.loop 30) t720
theorem t718_ok : t718.ok = true := Tree.ok_node (by decide +kernel) t716_ok t720_ok
noncomputable def t713 : Tree := .node t708 2688402330 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t718
theorem t713_ok : t713.ok = true := Tree.ok_node (by decide +kernel) t708_ok t718_ok
noncomputable def t703 : Tree := .node t694 1502639642 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) (.var 0)) [] (.loop 30) t713
theorem t703_ok : t703.ok = true := Tree.ok_node (by decide +kernel) t694_ok t713_ok
noncomputable def t723 : Tree := .node Tree.nil 2694739482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 3)))))) [] (.loop 30) Tree.nil
theorem t723_ok : t723.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t724 : Tree := .node t723 2695059994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) Tree.nil
theorem t724_ok : t724.ok = true := Tree.ok_node (by decide +kernel) t723_ok rfl
noncomputable def t726 : Tree := .node Tree.nil 2695813658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) Tree.nil
theorem t726_ok : t726.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t725 : Tree := .node t724 2695812634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t726
theorem t725_ok : t725.ok = true := Tree.ok_node (by decide +kernel) t724_ok t726_ok
noncomputable def t728 : Tree := .node Tree.nil 2696312346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t728_ok : t728.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t729 : Tree := .node t728 2696534554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1)))))) [0, 0, 0, 1, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t729_ok : t729.ok = true := Tree.ok_node (by decide +kernel) t728_ok rfl
noncomputable def t731 : Tree := .node Tree.nil 2696623642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) Tree.nil
theorem t731_ok : t731.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t730 : Tree := .node t729 2696574490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1)))))) [] (.loop 30) t731
theorem t730_ok : t730.ok = true := Tree.ok_node (by decide +kernel) t729_ok t731_ok
noncomputable def t727 : Tree := .node t725 2696132122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) t730
theorem t727_ok : t727.ok = true := Tree.ok_node (by decide +kernel) t725_ok t730_ok
noncomputable def t733 : Tree := .node Tree.nil 2696626902 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t733_ok : t733.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t734 : Tree := .node t733 2696627098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t734_ok : t734.ok = true := Tree.ok_node (by decide +kernel) t733_ok rfl
noncomputable def t736 : Tree := .node Tree.nil 2696634730 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t736_ok : t736.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t735 : Tree := .node t734 2696634486 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) t736
theorem t735_ok : t735.ok = true := Tree.ok_node (by decide +kernel) t734_ok t736_ok
noncomputable def t738 : Tree := .node Tree.nil 2697516570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t738_ok : t738.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t740 : Tree := .node Tree.nil 2697568666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t740_ok : t740.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t739 : Tree := .node t738 2697544506 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t740
theorem t739_ok : t739.ok = true := Tree.ok_node (by decide +kernel) t738_ok t740_ok
noncomputable def t737 : Tree := .node t735 2696634778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) t739
theorem t737_ok : t737.ok = true := Tree.ok_node (by decide +kernel) t735_ok t739_ok
noncomputable def t732 : Tree := .node t727 2696624666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t737
theorem t732_ok : t732.ok = true := Tree.ok_node (by decide +kernel) t727_ok t737_ok
noncomputable def t742 : Tree := .node Tree.nil 2697792666 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t742_ok : t742.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t743 : Tree := .node t742 2697885210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t743_ok : t743.ok = true := Tree.ok_node (by decide +kernel) t742_ok rfl
noncomputable def t745 : Tree := .node Tree.nil 2697904854 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t745_ok : t745.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t744 : Tree := .node t743 2697889354 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t745
theorem t744_ok : t744.ok = true := Tree.ok_node (by decide +kernel) t743_ok t745_ok
noncomputable def t747 : Tree := .node Tree.nil 2697937722 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 2)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t747_ok : t747.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t748 : Tree := .node t747 2698028346 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t748_ok : t748.ok = true := Tree.ok_node (by decide +kernel) t747_ok rfl
noncomputable def t750 : Tree := .node Tree.nil 2698032282 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t750_ok : t750.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t749 : Tree := .node t748 2698028698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t750
theorem t749_ok : t749.ok = true := Tree.ok_node (by decide +kernel) t748_ok t750_ok
noncomputable def t746 : Tree := .node t744 2697905050 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t749
theorem t746_ok : t746.ok = true := Tree.ok_node (by decide +kernel) t744_ok t749_ok
noncomputable def t752 : Tree := .node Tree.nil 2698582554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 0))))) [] (.loop 30) Tree.nil
theorem t752_ok : t752.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t753 : Tree := .node t752 2699341978 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 0))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t753_ok : t753.ok = true := Tree.ok_node (by decide +kernel) t752_ok rfl
noncomputable def t755 : Tree := .node Tree.nil 2699458074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t755_ok : t755.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t754 : Tree := .node t753 2699418138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1))))) [0] (.rcyc [0, 0, 0, 1] []) t755
theorem t754_ok : t754.ok = true := Tree.ok_node (by decide +kernel) t753_ok t755_ok
noncomputable def t757 : Tree := .node Tree.nil 2699518314 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t757_ok : t757.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t759 : Tree := .node Tree.nil 2699538586 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 2)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t759_ok : t759.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t758 : Tree := .node t757 2699518362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t759
theorem t758_ok : t758.ok = true := Tree.ok_node (by decide +kernel) t757_ok t759_ok
noncomputable def t756 : Tree := .node t754 2699518070 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t758
theorem t756_ok : t756.ok = true := Tree.ok_node (by decide +kernel) t754_ok t758_ok
noncomputable def t751 : Tree := .node t746 2698033738 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t756
theorem t751_ok : t751.ok = true := Tree.ok_node (by decide +kernel) t746_ok t756_ok
noncomputable def t741 : Tree := .node t732 2697704986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0))))) [] (.loop 30) t751
theorem t741_ok : t741.ok = true := Tree.ok_node (by decide +kernel) t732_ok t751_ok
noncomputable def t722 : Tree := .node t703 2693756442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) t741
theorem t722_ok : t722.ok = true := Tree.ok_node (by decide +kernel) t703_ok t741_ok
noncomputable def t684 : Tree := .node t646 1494641178 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.var 0)) [] (.loop 30) t722
theorem t684_ok : t684.ok = true := Tree.ok_node (by decide +kernel) t646_ok t722_ok
noncomputable def t761 : Tree := .node Tree.nil 2699824054 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t761_ok : t761.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t762 : Tree := .node t761 2699824758 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t762_ok : t762.ok = true := Tree.ok_node (by decide +kernel) t761_ok rfl
noncomputable def t764 : Tree := .node Tree.nil 2699830198 (.app (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t764_ok : t764.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t763 : Tree := .node t762 2699829658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t764
theorem t763_ok : t763.ok = true := Tree.ok_node (by decide +kernel) t762_ok t764_ok
noncomputable def t766 : Tree := .node Tree.nil 2699832154 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t766_ok : t766.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t767 : Tree := .node t766 2699832534 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t767_ok : t767.ok = true := Tree.ok_node (by decide +kernel) t766_ok rfl
noncomputable def t769 : Tree := .node Tree.nil 2699832730 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t769_ok : t769.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t768 : Tree := .node t767 2699832630 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t769
theorem t768_ok : t768.ok = true := Tree.ok_node (by decide +kernel) t767_ok t769_ok
noncomputable def t765 : Tree := .node t763 2699832150 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t768
theorem t765_ok : t765.ok = true := Tree.ok_node (by decide +kernel) t763_ok t768_ok
noncomputable def t771 : Tree := .node Tree.nil 2699832986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t771_ok : t771.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t772 : Tree := .node t771 2699834070 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t772_ok : t772.ok = true := Tree.ok_node (by decide +kernel) t771_ok rfl
noncomputable def t774 : Tree := .node Tree.nil 2699835754 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t774_ok : t774.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t773 : Tree := .node t772 2699834266 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t774
theorem t773_ok : t773.ok = true := Tree.ok_node (by decide +kernel) t772_ok t774_ok
noncomputable def t776 : Tree := .node Tree.nil 2703414810 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 0)))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t776_ok : t776.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t778 : Tree := .node Tree.nil 2710599194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t778_ok : t778.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t777 : Tree := .node t776 2703464986 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t778
theorem t777_ok : t777.ok = true := Tree.ok_node (by decide +kernel) t776_ok t778_ok
noncomputable def t775 : Tree := .node t773 2699835802 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t777
theorem t775_ok : t775.ok = true := Tree.ok_node (by decide +kernel) t773_ok t777_ok
noncomputable def t770 : Tree := .node t765 2699832938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t775
theorem t770_ok : t770.ok = true := Tree.ok_node (by decide +kernel) t765_ok t775_ok
noncomputable def t780 : Tree := .node Tree.nil 2710673946 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 1)))) [] (.spine 1 30) Tree.nil
theorem t780_ok : t780.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t781 : Tree := .node t780 2710675818 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t781_ok : t781.ok = true := Tree.ok_node (by decide +kernel) t780_ok rfl
noncomputable def t783 : Tree := .node Tree.nil 2711165466 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t783_ok : t783.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t782 : Tree := .node t781 2710675866 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t783
theorem t782_ok : t782.ok = true := Tree.ok_node (by decide +kernel) t781_ok t783_ok
noncomputable def t785 : Tree := .node Tree.nil 2718407194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3))))))) [] (.loop 30) Tree.nil
theorem t785_ok : t785.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t786 : Tree := .node t785 2718800410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t786_ok : t786.ok = true := Tree.ok_node (by decide +kernel) t785_ok rfl
noncomputable def t788 : Tree := .node Tree.nil 2718922266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.lam (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 1, 0, 0] [2]) Tree.nil
theorem t788_ok : t788.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t787 : Tree := .node t786 2718865946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) t788
theorem t787_ok : t787.ok = true := Tree.ok_node (by decide +kernel) t786_ok t788_ok
noncomputable def t784 : Tree := .node t782 2718013978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) t787
theorem t784_ok : t784.ok = true := Tree.ok_node (by decide +kernel) t782_ok t787_ok
noncomputable def t790 : Tree := .node Tree.nil 2719171286 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 1] (.loop 30) Tree.nil
theorem t790_ok : t790.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t791 : Tree := .node t790 2719171482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t791_ok : t791.ok = true := Tree.ok_node (by decide +kernel) t790_ok rfl
noncomputable def t793 : Tree := .node Tree.nil 2719574554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t793_ok : t793.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t792 : Tree := .node t791 2719193626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.lam (.var 0)))))) [] (.loop 30) t793
theorem t792_ok : t792.ok = true := Tree.ok_node (by decide +kernel) t791_ok t793_ok
noncomputable def t795 : Tree := .node Tree.nil 2719588470 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t795_ok : t795.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t797 : Tree := .node Tree.nil 2719588762 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0] (.spine 1 30) Tree.nil
theorem t797_ok : t797.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t796 : Tree := .node t795 2719588714 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.spine 2 30) t797
theorem t796_ok : t796.ok = true := Tree.ok_node (by decide +kernel) t795_ok t797_ok
noncomputable def t794 : Tree := .node t792 2719586842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) t796
theorem t794_ok : t794.ok = true := Tree.ok_node (by decide +kernel) t792_ok t796_ok
noncomputable def t789 : Tree := .node t784 2719143450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0)))))) [0] (.rcyc [0, 0, 1] [0]) t794
theorem t789_ok : t789.ok = true := Tree.ok_node (by decide +kernel) t784_ok t794_ok
noncomputable def t779 : Tree := .node t770 2710661658 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 1)))) [] (.spine 1 30) t789
theorem t779_ok : t779.ok = true := Tree.ok_node (by decide +kernel) t770_ok t789_ok
noncomputable def t799 : Tree := .node Tree.nil 2720229914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))))) [] (.sloop 1 16) Tree.nil
theorem t799_ok : t799.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t800 : Tree := .node t799 2720246298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t800_ok : t800.ok = true := Tree.ok_node (by decide +kernel) t799_ok rfl
noncomputable def t802 : Tree := .node Tree.nil 2720328218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t802_ok : t802.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t801 : Tree := .node t800 2720324122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.lam (.var 0)))))] [] 0) t802
theorem t801_ok : t801.ok = true := Tree.ok_node (by decide +kernel) t800_ok t802_ok
noncomputable def t804 : Tree := .node Tree.nil 2720426522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t804_ok : t804.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t805 : Tree := .node t804 2720438810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t805_ok : t805.ok = true := Tree.ok_node (by decide +kernel) t804_ok rfl
noncomputable def t807 : Tree := .node Tree.nil 2720905754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 2) (.app (.var 1) (.var 0))))))) [0] .open3 Tree.nil
theorem t807_ok : t807.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t806 : Tree := .node t805 2720639514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))) [] (.sloop 1 16) t807
theorem t806_ok : t806.ok = true := Tree.ok_node (by decide +kernel) t805_ok t807_ok
noncomputable def t803 : Tree := .node t801 2720373274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0))))))) [] (.loop 30) t806
theorem t803_ok : t803.ok = true := Tree.ok_node (by decide +kernel) t801_ok t806_ok
noncomputable def t809 : Tree := .node Tree.nil 2720978458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 1, 0, 1] [1]) Tree.nil
theorem t809_ok : t809.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t810 : Tree := .node t809 2720979482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t810_ok : t810.ok = true := Tree.ok_node (by decide +kernel) t809_ok rfl
noncomputable def t812 : Tree := .node Tree.nil 2721297946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))))) [0, 0] (.rcyc [1, 0, 0, 0] [1]) Tree.nil
theorem t812_ok : t812.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t811 : Tree := .node t810 2721212954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) t812
theorem t811_ok : t811.ok = true := Tree.ok_node (by decide +kernel) t810_ok t812_ok
noncomputable def t814 : Tree := .node Tree.nil 2721370266 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t814_ok : t814.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t816 : Tree := .node Tree.nil 2721384682 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t816_ok : t816.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t815 : Tree := .node t814 2721384666 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t816
theorem t815_ok : t815.ok = true := Tree.ok_node (by decide +kernel) t814_ok t816_ok
noncomputable def t813 : Tree := .node t811 2721356314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t815
theorem t813_ok : t813.ok = true := Tree.ok_node (by decide +kernel) t811_ok t815_ok
noncomputable def t808 : Tree := .node t803 2720971290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 2) (.app (.var 0) (.var 1))))))) [0, 0] (.rcyc [0, 0, 1, 0, 1] [0]) t813
theorem t808_ok : t808.ok = true := Tree.ok_node (by decide +kernel) t803_ok t813_ok
noncomputable def t818 : Tree := .node Tree.nil 2721385066 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t818_ok : t818.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t819 : Tree := .node t818 2721385626 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t819_ok : t819.ok = true := Tree.ok_node (by decide +kernel) t818_ok rfl
noncomputable def t821 : Tree := .node Tree.nil 2721481882 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t821_ok : t821.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t820 : Tree := .node t819 2721454618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t821
theorem t820_ok : t820.ok = true := Tree.ok_node (by decide +kernel) t819_ok t821_ok
noncomputable def t823 : Tree := .node Tree.nil 2721716762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t823_ok : t823.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t824 : Tree := .node t823 2721744026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t824_ok : t824.ok = true := Tree.ok_node (by decide +kernel) t823_ok rfl
noncomputable def t826 : Tree := .node Tree.nil 2721790490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1, 0] [1]) Tree.nil
theorem t826_ok : t826.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t825 : Tree := .node t824 2721789466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) t826
theorem t825_ok : t825.ok = true := Tree.ok_node (by decide +kernel) t824_ok t826_ok
noncomputable def t822 : Tree := .node t820 2721700378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) t825
theorem t822_ok : t822.ok = true := Tree.ok_node (by decide +kernel) t820_ok t825_ok
noncomputable def t828 : Tree := .node Tree.nil 2721792922 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t828_ok : t828.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t829 : Tree := .node t828 2721800310 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [1]) Tree.nil
theorem t829_ok : t829.ok = true := Tree.ok_node (by decide +kernel) t828_ok rfl
noncomputable def t831 : Tree := .node Tree.nil 2721800602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0, 0, 0] (.rcyc [1, 0, 0] [1]) Tree.nil
theorem t831_ok : t831.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t830 : Tree := .node t829 2721800554 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0, 0, 1, 0, 0, 0] (.rcyc [1, 0, 0] [0, 2]) t831
theorem t830_ok : t830.ok = true := Tree.ok_node (by decide +kernel) t829_ok t831_ok
noncomputable def t833 : Tree := .node Tree.nil 2721896986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 2)))))) [0] .open4 Tree.nil
theorem t833_ok : t833.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t835 : Tree := .node Tree.nil 2721946138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t835_ok : t835.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t834 : Tree := .node t833 2721901082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 2)))))) [] (.loop 30) t835
theorem t834_ok : t834.ok = true := Tree.ok_node (by decide +kernel) t833_ok t835_ok
noncomputable def t832 : Tree := .node t830 2721815066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 2) (.var 1)))))) [] (.loop 30) t834
theorem t832_ok : t832.ok = true := Tree.ok_node (by decide +kernel) t830_ok t834_ok
noncomputable def t827 : Tree := .node t822 2721792726 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [0, 1] (.loop 30) t832
theorem t827_ok : t827.ok = true := Tree.ok_node (by decide +kernel) t822_ok t832_ok
noncomputable def t817 : Tree := .node t808 2721384858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t827
theorem t817_ok : t817.ok = true := Tree.ok_node (by decide +kernel) t808_ok t827_ok
noncomputable def t798 : Tree := .node t779 2720225818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t817
theorem t798_ok : t798.ok = true := Tree.ok_node (by decide +kernel) t779_ok t817_ok
noncomputable def t837 : Tree := .node Tree.nil 2722687514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t837_ok : t837.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t838 : Tree := .node t837 2722732570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t838_ok : t838.ok = true := Tree.ok_node (by decide +kernel) t837_ok rfl
noncomputable def t840 : Tree := .node Tree.nil 2722943130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t840_ok : t840.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t839 : Tree := .node t838 2722929178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) t840
theorem t839_ok : t839.ok = true := Tree.ok_node (by decide +kernel) t838_ok t840_ok
noncomputable def t842 : Tree := .node Tree.nil 2722957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t842_ok : t842.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t843 : Tree := .node t842 2722957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t843_ok : t843.ok = true := Tree.ok_node (by decide +kernel) t842_ok rfl
noncomputable def t845 : Tree := .node Tree.nil 2724489754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t845_ok : t845.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t844 : Tree := .node t843 2723748378 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.lam (.var 0))))) [] (.loop 30) t845
theorem t844_ok : t844.ok = true := Tree.ok_node (by decide +kernel) t843_ok t845_ok
noncomputable def t841 : Tree := .node t839 2722957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t844
theorem t841_ok : t841.ok = true := Tree.ok_node (by decide +kernel) t839_ok t844_ok
noncomputable def t847 : Tree := .node Tree.nil 2724627610 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) Tree.nil
theorem t847_ok : t847.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t848 : Tree := .node t847 2724796954 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t848_ok : t848.ok = true := Tree.ok_node (by decide +kernel) t847_ok rfl
noncomputable def t850 : Tree := .node Tree.nil 2725462742 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0, 1] (.loop 30) Tree.nil
theorem t850_ok : t850.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t849 : Tree := .node t848 2725434906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 2))))) [0] (.rcyc [0, 0, 1] [0]) t850
theorem t849_ok : t849.ok = true := Tree.ok_node (by decide +kernel) t848_ok t850_ok
noncomputable def t852 : Tree := .node Tree.nil 2725485082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t852_ok : t852.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t854 : Tree := .node Tree.nil 2726664730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t854_ok : t854.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t853 : Tree := .node t852 2726614554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))) [0, 0] (.rcyc [1, 0, 0] [0]) t854
theorem t853_ok : t853.ok = true := Tree.ok_node (by decide +kernel) t852_ok t854_ok
noncomputable def t851 : Tree := .node t849 2725462938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [0] (.spine 1 30) t853
theorem t851_ok : t851.ok = true := Tree.ok_node (by decide +kernel) t849_ok t853_ok
noncomputable def t846 : Tree := .node t841 2724502042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1))))) [] (.loop 30) t851
theorem t846_ok : t846.ok = true := Tree.ok_node (by decide +kernel) t841_ok t851_ok
noncomputable def t856 : Tree := .node Tree.nil 2726730266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t856_ok : t856.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t857 : Tree := .node t856 2727269914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 1, 0, 1, 0] [0]) Tree.nil
theorem t857_ok : t857.ok = true := Tree.ok_node (by decide +kernel) t856_ok rfl
noncomputable def t859 : Tree := .node Tree.nil 2727647770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))), (1, (.app (.lam (.ref 1)) (.lam (.var 0))))] [] 0) Tree.nil
theorem t859_ok : t859.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t858 : Tree := .node t857 2727270938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 0, 1, 0] [1]) t859
theorem t858_ok : t858.ok = true := Tree.ok_node (by decide +kernel) t857_ok t859_ok
noncomputable def t861 : Tree := .node Tree.nil 2728008218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1)))))] [] 0) Tree.nil
theorem t861_ok : t861.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t862 : Tree := .node t861 2728035482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t862_ok : t862.ok = true := Tree.ok_node (by decide +kernel) t861_ok rfl
noncomputable def t864 : Tree := .node Tree.nil 2728237594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t864_ok : t864.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t863 : Tree := .node t862 2728187418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))))) [0, 0] (.rcyc [1, 0, 0] [0]) t864
theorem t863_ok : t863.ok = true := Tree.ok_node (by decide +kernel) t862_ok t864_ok
noncomputable def t860 : Tree := .node t858 2727661722 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t863
theorem t860_ok : t860.ok = true := Tree.ok_node (by decide +kernel) t858_ok t863_ok
noncomputable def t866 : Tree := .node Tree.nil 2729269786 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0, 0] (.rcyc [0, 1, 0, 0, 0, 0] [0]) Tree.nil
theorem t866_ok : t866.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t867 : Tree := .node t866 2729273882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] [0]) Tree.nil
theorem t867_ok : t867.ok = true := Tree.ok_node (by decide +kernel) t866_ok rfl
noncomputable def t869 : Tree := .node Tree.nil 2729663002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0, 0, 0] (.rcyc [0, 1, 0, 0, 0] [0]) Tree.nil
theorem t869_ok : t869.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t868 : Tree := .node t867 2729661978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0, 0] [0]) t869
theorem t868_ok : t868.ok = true := Tree.ok_node (by decide +kernel) t867_ok t869_ok
noncomputable def t871 : Tree := .node Tree.nil 2729761306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t871_ok : t871.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t873 : Tree := .node Tree.nil 2729784858 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 0, 0, 1] [0]) Tree.nil
theorem t873_ok : t873.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t872 : Tree := .node t871 2729765402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 0, 1] [0]) t873
theorem t872_ok : t872.ok = true := Tree.ok_node (by decide +kernel) t871_ok t873_ok
noncomputable def t870 : Tree := .node t868 2729760282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 0] [0]) t872
theorem t870_ok : t870.ok = true := Tree.ok_node (by decide +kernel) t868_ok t872_ok
noncomputable def t865 : Tree := .node t860 2729268762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0] (.rcyc [1, 0, 1, 0, 0, 1, 0, 0] [0]) t870
theorem t865_ok : t865.ok = true := Tree.ok_node (by decide +kernel) t860_ok t870_ok
noncomputable def t855 : Tree := .node t846 2726717978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))))) [] (.loop 30) t865
theorem t855_ok : t855.ok = true := Tree.ok_node (by decide +kernel) t846_ok t865_ok
noncomputable def t875 : Tree := .node Tree.nil 2729788118 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 1] (.loop 30) Tree.nil
theorem t875_ok : t875.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t876 : Tree := .node t875 2729788314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t876_ok : t876.ok = true := Tree.ok_node (by decide +kernel) t875_ok rfl
noncomputable def t878 : Tree := .node Tree.nil 2729795946 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 0, 0, 1] [0]) Tree.nil
theorem t878_ok : t878.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t877 : Tree := .node t876 2729795702 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 1, 0, 0] [0, 1]) t878
theorem t877_ok : t877.ok = true := Tree.ok_node (by decide +kernel) t876_ok t878_ok
noncomputable def t880 : Tree := .node Tree.nil 2729810458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t880_ok : t880.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t881 : Tree := .node t880 2729812086 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [0, 0, 0, 1] [0, 1]) Tree.nil
theorem t881_ok : t881.ok = true := Tree.ok_node (by decide +kernel) t880_ok rfl
noncomputable def t883 : Tree := .node Tree.nil 2729812378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0, 0, 0, 0] (.rcyc [0, 1, 0, 0] [0]) Tree.nil
theorem t883_ok : t883.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t882 : Tree := .node t881 2729812330 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0, 0, 0, 0, 0] (.rcyc [0, 1, 0, 0] [0]) t883
theorem t882_ok : t882.ok = true := Tree.ok_node (by decide +kernel) t881_ok t883_ok
noncomputable def t879 : Tree := .node t877 2729795994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) t882
theorem t879_ok : t879.ok = true := Tree.ok_node (by decide +kernel) t877_ok t882_ok
noncomputable def t885 : Tree := .node Tree.nil 2729875994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t885_ok : t885.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t886 : Tree := .node t885 2730076698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t886_ok : t886.ok = true := Tree.ok_node (by decide +kernel) t885_ok rfl
noncomputable def t888 : Tree := .node Tree.nil 2730138138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t888_ok : t888.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t887 : Tree := .node t886 2730125850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))))) [] (.loop 30) t888
theorem t887_ok : t887.ok = true := Tree.ok_node (by decide +kernel) t886_ok t888_ok
noncomputable def t890 : Tree := .node Tree.nil 2731235866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))))) [0] (.rcyc [0, 0, 0, 0, 1] [0]) Tree.nil
theorem t890_ok : t890.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t892 : Tree := .node Tree.nil 2731357722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t892_ok : t892.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t891 : Tree := .node t890 2731333146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0, 0] [0]) t892
theorem t891_ok : t891.ok = true := Tree.ok_node (by decide +kernel) t890_ok t892_ok
noncomputable def t889 : Tree := .node t887 2731234842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [0, 0] (.rcyc [1, 0, 0, 1, 0, 0, 0] [0]) t891
theorem t889_ok : t889.ok = true := Tree.ok_node (by decide +kernel) t887_ok t891_ok
noncomputable def t884 : Tree := .node t879 2729863706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))))) [] (.loop 30) t889
theorem t884_ok : t884.ok = true := Tree.ok_node (by decide +kernel) t879_ok t889_ok
noncomputable def t894 : Tree := .node Tree.nil 2731360982 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t894_ok : t894.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t895 : Tree := .node t894 2731361178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t895_ok : t895.ok = true := Tree.ok_node (by decide +kernel) t894_ok rfl
noncomputable def t897 : Tree := .node Tree.nil 2731368810 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0, 1, 0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t897_ok : t897.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t896 : Tree := .node t895 2731368566 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0, 0] (.rcyc [1, 0, 0] [0, 1]) t897
theorem t896_ok : t896.ok = true := Tree.ok_node (by decide +kernel) t895_ok t897_ok
noncomputable def t899 : Tree := .node Tree.nil 2731383322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t899_ok : t899.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t900 : Tree := .node t899 2731436570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t900_ok : t900.ok = true := Tree.ok_node (by decide +kernel) t899_ok rfl
noncomputable def t902 : Tree := .node Tree.nil 2731454618 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 1)) (.var 0))))) [0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t902_ok : t902.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t901 : Tree := .node t900 2731448858 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t902
theorem t901_ok : t901.ok = true := Tree.ok_node (by decide +kernel) t900_ok t902_ok
noncomputable def t898 : Tree := .node t896 2731368858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) t901
theorem t898_ok : t898.ok = true := Tree.ok_node (by decide +kernel) t896_ok t901_ok
noncomputable def t904 : Tree := .node Tree.nil 2731678234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t904_ok : t904.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t905 : Tree := .node t904 2731692186 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t905_ok : t905.ok = true := Tree.ok_node (by decide +kernel) t904_ok rfl
noncomputable def t907 : Tree := .node Tree.nil 2731726362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t907_ok : t907.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t906 : Tree := .node t905 2731701786 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 2))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t907
theorem t906_ok : t906.ok = true := Tree.ok_node (by decide +kernel) t905_ok t907_ok
noncomputable def t909 : Tree := .node Tree.nil 2731731482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t909_ok : t909.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t911 : Tree := .node Tree.nil 2731751962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t911_ok : t911.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t910 : Tree := .node t909 2731750938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t911
theorem t910_ok : t910.ok = true := Tree.ok_node (by decide +kernel) t909_ok t911_ok
noncomputable def t908 : Tree := .node t906 2731727386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) t910
theorem t908_ok : t908.ok = true := Tree.ok_node (by decide +kernel) t906_ok t910_ok
noncomputable def t903 : Tree := .node t898 2731677210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t908
theorem t903_ok : t903.ok = true := Tree.ok_node (by decide +kernel) t898_ok t908_ok
noncomputable def t893 : Tree := .node t884 2731358746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0, 0] (.rcyc [1, 0, 0, 0] [0]) t903
theorem t893_ok : t893.ok = true := Tree.ok_node (by decide +kernel) t884_ok t903_ok
noncomputable def t874 : Tree := .node t855 2729785882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 0, 0, 0, 0] [0]) t893
theorem t874_ok : t874.ok = true := Tree.ok_node (by decide +kernel) t855_ok t893_ok
noncomputable def t836 : Tree := .node t798 2722683418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t874
theorem t836_ok : t836.ok = true := Tree.ok_node (by decide +kernel) t798_ok t874_ok
noncomputable def t760 : Tree := .node t684 2699631130 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 1))))) [] (.loop 30) t836
theorem t760_ok : t760.ok = true := Tree.ok_node (by decide +kernel) t684_ok t836_ok
noncomputable def t913 : Tree := .node Tree.nil 2731754394 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t913_ok : t913.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t914 : Tree := .node t913 2731761782 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t914_ok : t914.ok = true := Tree.ok_node (by decide +kernel) t913_ok rfl
noncomputable def t916 : Tree := .node Tree.nil 2731762074 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t916_ok : t916.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t915 : Tree := .node t914 2731762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0, 0, 1] (.rcyc [0, 1] [0]) t916
theorem t915_ok : t915.ok = true := Tree.ok_node (by decide +kernel) t914_ok t916_ok
noncomputable def t918 : Tree := .node Tree.nil 2731778166 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 0, 1] [0, 1]) Tree.nil
theorem t918_ok : t918.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t919 : Tree := .node t918 2731778410 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0, 0, 0, 0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t919_ok : t919.ok = true := Tree.ok_node (by decide +kernel) t918_ok rfl
noncomputable def t921 : Tree := .node Tree.nil 2731805622 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t921_ok : t921.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t920 : Tree := .node t919 2731778458 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.rcyc [1, 0, 0] [0]) t921
theorem t920_ok : t920.ok = true := Tree.ok_node (by decide +kernel) t919_ok t921_ok
noncomputable def t917 : Tree := .node t915 2731776538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.app (.var 0) (.var 0))))) [] (.loop 30) t920
theorem t917_ok : t917.ok = true := Tree.ok_node (by decide +kernel) t915_ok t920_ok
noncomputable def t923 : Tree := .node Tree.nil 2731811226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t923_ok : t923.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t924 : Tree := .node t923 2731811766 (.app (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1, 0] (.loop 30) Tree.nil
theorem t924_ok : t924.ok = true := Tree.ok_node (by decide +kernel) t923_ok rfl
noncomputable def t926 : Tree := .node Tree.nil 2731813722 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t926_ok : t926.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t925 : Tree := .node t924 2731813718 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t926
theorem t925_ok : t925.ok = true := Tree.ok_node (by decide +kernel) t924_ok t926_ok
noncomputable def t928 : Tree := .node Tree.nil 2731814198 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t928_ok : t928.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t930 : Tree := .node Tree.nil 2731814298 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t930_ok : t930.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t929 : Tree := .node t928 2731814202 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) t930
theorem t929_ok : t929.ok = true := Tree.ok_node (by decide +kernel) t928_ok t930_ok
noncomputable def t927 : Tree := .node t925 2731814102 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.spine 1 30) t929
theorem t927_ok : t927.ok = true := Tree.ok_node (by decide +kernel) t925_ok t929_ok
noncomputable def t922 : Tree := .node t917 2731806326 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t927
theorem t922_ok : t922.ok = true := Tree.ok_node (by decide +kernel) t917_ok t927_ok
noncomputable def t932 : Tree := .node Tree.nil 2731814554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t932_ok : t932.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t933 : Tree := .node t932 2731815638 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t933_ok : t933.ok = true := Tree.ok_node (by decide +kernel) t932_ok rfl
noncomputable def t935 : Tree := .node Tree.nil 2731817322 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t935_ok : t935.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t934 : Tree := .node t933 2731815834 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t935
theorem t934_ok : t934.ok = true := Tree.ok_node (by decide +kernel) t933_ok t935_ok
noncomputable def t937 : Tree := .node Tree.nil 2731934190 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [0, 1] [0, 1, 2]) Tree.nil
theorem t937_ok : t937.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t938 : Tree := .node t937 2731935194 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [1, 0] [1, 1]) Tree.nil
theorem t938_ok : t938.ok = true := Tree.ok_node (by decide +kernel) t937_ok rfl
noncomputable def t940 : Tree := .node Tree.nil 2731937946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t940_ok : t940.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t939 : Tree := .node t938 2731935350 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.rcyc [1, 0] [0, 1]) t940
theorem t939_ok : t939.ok = true := Tree.ok_node (by decide +kernel) t938_ok t940_ok
noncomputable def t936 : Tree := .node t934 2731817370 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t939
theorem t936_ok : t936.ok = true := Tree.ok_node (by decide +kernel) t934_ok t939_ok
noncomputable def t942 : Tree := .node Tree.nil 2731938714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t942_ok : t942.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t943 : Tree := .node t942 2731939242 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t943_ok : t943.ok = true := Tree.ok_node (by decide +kernel) t942_ok rfl
noncomputable def t945 : Tree := .node Tree.nil 2731939482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t945_ok : t945.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t944 : Tree := .node t943 2731939434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0, 0] (.rcyc [1, 0] [0]) t945
theorem t944_ok : t944.ok = true := Tree.ok_node (by decide +kernel) t943_ok t945_ok
noncomputable def t947 : Tree := .node Tree.nil 2731940250 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t947_ok : t947.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t949 : Tree := .node Tree.nil 2732169754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) Tree.nil
theorem t949_ok : t949.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t948 : Tree := .node t947 2732157466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 1) (.var 0))))) [] (.loop 30) t949
theorem t948_ok : t948.ok = true := Tree.ok_node (by decide +kernel) t947_ok t949_ok
noncomputable def t946 : Tree := .node t944 2731940202 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) t948
theorem t946_ok : t946.ok = true := Tree.ok_node (by decide +kernel) t944_ok t948_ok
noncomputable def t941 : Tree := .node t936 2731938266 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0] (.rcyc [0, 1] [0]) t946
theorem t941_ok : t941.ok = true := Tree.ok_node (by decide +kernel) t936_ok t946_ok
noncomputable def t931 : Tree := .node t922 2731814506 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t941
theorem t931_ok : t931.ok = true := Tree.ok_node (by decide +kernel) t922_ok t941_ok
noncomputable def t951 : Tree := .node Tree.nil 2732171626 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t951_ok : t951.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t952 : Tree := .node t951 2732171674 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t952_ok : t952.ok = true := Tree.ok_node (by decide +kernel) t951_ok rfl
noncomputable def t954 : Tree := .node Tree.nil 2733009434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t954_ok : t954.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t953 : Tree := .node t952 2732960282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))))) [] (.loop 30) t954
theorem t953_ok : t953.ok = true := Tree.ok_node (by decide +kernel) t952_ok t954_ok
noncomputable def t956 : Tree := .node Tree.nil 2733023350 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t956_ok : t956.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t957 : Tree := .node t956 2733023594 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.spine 1 30) Tree.nil
theorem t957_ok : t957.ok = true := Tree.ok_node (by decide +kernel) t956_ok rfl
noncomputable def t959 : Tree := .node Tree.nil 2733206042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t959_ok : t959.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t958 : Tree := .node t957 2733023642 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0] (.spine 1 30) t959
theorem t958_ok : t958.ok = true := Tree.ok_node (by decide +kernel) t957_ok t959_ok
noncomputable def t955 : Tree := .node t953 2733021722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t958
theorem t955_ok : t955.ok = true := Tree.ok_node (by decide +kernel) t953_ok t958_ok
noncomputable def t961 : Tree := .node Tree.nil 2733219958 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t961_ok : t961.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t962 : Tree := .node t961 2733220202 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [0, 0] (.spine 2 30) Tree.nil
theorem t962_ok : t962.ok = true := Tree.ok_node (by decide +kernel) t961_ok rfl
noncomputable def t964 : Tree := .node Tree.nil 2736803994 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t964_ok : t964.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t963 : Tree := .node t962 2733220250 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [0] (.spine 1 30) t964
theorem t963_ok : t963.ok = true := Tree.ok_node (by decide +kernel) t962_ok t964_ok
noncomputable def t966 : Tree := .node Tree.nil 2736890218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t966_ok : t966.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t968 : Tree := .node Tree.nil 2736941594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 1))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t968_ok : t968.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t967 : Tree := .node t966 2736902298 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t968
theorem t967_ok : t967.ok = true := Tree.ok_node (by decide +kernel) t966_ok t968_ok
noncomputable def t965 : Tree := .node t963 2736888346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t967
theorem t965_ok : t965.ok = true := Tree.ok_node (by decide +kernel) t963_ok t967_ok
noncomputable def t960 : Tree := .node t955 2733218330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) t965
theorem t960_ok : t960.ok = true := Tree.ok_node (by decide +kernel) t955_ok t965_ok
noncomputable def t970 : Tree := .node Tree.nil 2737026586 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [0] (.rcyc [0, 0, 1, 0] [1]) Tree.nil
theorem t970_ok : t970.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t971 : Tree := .node t970 2737084954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t971_ok : t971.ok = true := Tree.ok_node (by decide +kernel) t970_ok rfl
noncomputable def t973 : Tree := .node Tree.nil 2737113322 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t973_ok : t973.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t972 : Tree := .node t971 2737111670 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t973
theorem t972_ok : t972.ok = true := Tree.ok_node (by decide +kernel) t971_ok t973_ok
noncomputable def t975 : Tree := .node Tree.nil 2737113706 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t975_ok : t975.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t976 : Tree := .node t975 2737114266 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t976_ok : t976.ok = true := Tree.ok_node (by decide +kernel) t975_ok rfl
noncomputable def t978 : Tree := .node Tree.nil 2737393818 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t978_ok : t978.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t977 : Tree := .node t976 2737210522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t978
theorem t977_ok : t977.ok = true := Tree.ok_node (by decide +kernel) t976_ok t978_ok
noncomputable def t974 : Tree := .node t972 2737113498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t977
theorem t974_ok : t974.ok = true := Tree.ok_node (by decide +kernel) t972_ok t977_ok
noncomputable def t980 : Tree := .node Tree.nil 2737527322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))) (.var 0)))) [0] (.rcyc [0, 0, 0, 0, 0, 1] [0]) Tree.nil
theorem t980_ok : t980.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t981 : Tree := .node t980 2737624602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [0, 0] (.rcyc [0, 1, 0, 0] [0]) Tree.nil
theorem t981_ok : t981.ok = true := Tree.ok_node (by decide +kernel) t980_ok rfl
noncomputable def t983 : Tree := .node Tree.nil 2737650202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t983_ok : t983.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t982 : Tree := .node t981 2737649178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) t983
theorem t982_ok : t982.ok = true := Tree.ok_node (by decide +kernel) t981_ok t983_ok
noncomputable def t985 : Tree := .node Tree.nil 2737652634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t985_ok : t985.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t987 : Tree := .node Tree.nil 2737660266 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0, 0, 1, 0, 0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t987_ok : t987.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t986 : Tree := .node t985 2737660022 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.rcyc [0, 0, 1] [0, 1]) t987
theorem t986_ok : t986.ok = true := Tree.ok_node (by decide +kernel) t985_ok t987_ok
noncomputable def t984 : Tree := .node t982 2737652438 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 1] (.loop 30) t986
theorem t984_ok : t984.ok = true := Tree.ok_node (by decide +kernel) t982_ok t986_ok
noncomputable def t979 : Tree := .node t974 2737526298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [0, 0] (.rcyc [0, 1, 0, 0, 1, 0, 0] [0]) t984
theorem t979_ok : t979.ok = true := Tree.ok_node (by decide +kernel) t974_ok t984_ok
noncomputable def t969 : Tree := .node t960 2737000602 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t979
theorem t969_ok : t969.ok = true := Tree.ok_node (by decide +kernel) t960_ok t979_ok
noncomputable def t950 : Tree := .node t931 2732171382 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [0, 0] (.loop 30) t969
theorem t950_ok : t950.ok = true := Tree.ok_node (by decide +kernel) t931_ok t969_ok
noncomputable def t989 : Tree := .node Tree.nil 2737674778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t989_ok : t989.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t990 : Tree := .node t989 2737728026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t990_ok : t990.ok = true := Tree.ok_node (by decide +kernel) t989_ok rfl
noncomputable def t992 : Tree := .node Tree.nil 2737754266 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t992_ok : t992.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t991 : Tree := .node t990 2737740314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))) (.var 0)))) [] (.loop 30) t992
theorem t991_ok : t991.ok = true := Tree.ok_node (by decide +kernel) t990_ok t992_ok
noncomputable def t994 : Tree := .node Tree.nil 2738017818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [0] (.rcyc [0, 0, 0, 1] [0]) Tree.nil
theorem t994_ok : t994.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t995 : Tree := .node t994 2738045654 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t995_ok : t995.ok = true := Tree.ok_node (by decide +kernel) t994_ok rfl
noncomputable def t997 : Tree := .node Tree.nil 2738067994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t997_ok : t997.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t996 : Tree := .node t995 2738045850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t997
theorem t996_ok : t996.ok = true := Tree.ok_node (by decide +kernel) t995_ok t997_ok
noncomputable def t993 : Tree := .node t991 2737983642 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) t996
theorem t993_ok : t993.ok = true := Tree.ok_node (by decide +kernel) t991_ok t996_ok
noncomputable def t999 : Tree := .node Tree.nil 2738097782 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t999_ok : t999.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1000 : Tree := .node t999 2738102682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1000_ok : t1000.ok = true := Tree.ok_node (by decide +kernel) t999_ok rfl
noncomputable def t1002 : Tree := .node Tree.nil 2738103450 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1002_ok : t1002.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1001 : Tree := .node t1000 2738103222 (.app (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1, 0] (.loop 30) t1002
theorem t1001_ok : t1001.ok = true := Tree.ok_node (by decide +kernel) t1000_ok t1002_ok
noncomputable def t1004 : Tree := .node Tree.nil 2738105178 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1004_ok : t1004.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1006 : Tree := .node Tree.nil 2738105654 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1006_ok : t1006.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1005 : Tree := .node t1004 2738105558 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t1006
theorem t1005_ok : t1005.ok = true := Tree.ok_node (by decide +kernel) t1004_ok t1006_ok
noncomputable def t1003 : Tree := .node t1001 2738105174 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1, 0] (.spine 2 30) t1005
theorem t1003_ok : t1003.ok = true := Tree.ok_node (by decide +kernel) t1001_ok t1005_ok
noncomputable def t998 : Tree := .node t993 2738097078 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 2 30) t1003
theorem t998_ok : t998.ok = true := Tree.ok_node (by decide +kernel) t993_ok t1003_ok
noncomputable def t1008 : Tree := .node Tree.nil 2738105754 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1008_ok : t1008.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1009 : Tree := .node t1008 2738105962 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t1009_ok : t1009.ok = true := Tree.ok_node (by decide +kernel) t1008_ok rfl
noncomputable def t1011 : Tree := .node Tree.nil 2738107094 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1011_ok : t1011.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1010 : Tree := .node t1009 2738106010 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1011
theorem t1010_ok : t1010.ok = true := Tree.ok_node (by decide +kernel) t1009_ok t1011_ok
noncomputable def t1013 : Tree := .node Tree.nil 2738108778 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1013_ok : t1013.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1014 : Tree := .node t1013 2738108826 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1014_ok : t1014.ok = true := Tree.ok_node (by decide +kernel) t1013_ok rfl
noncomputable def t1016 : Tree := .node Tree.nil 2738461210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1016_ok : t1016.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1015 : Tree := .node t1014 2738448922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)) (.var 0)))) [] (.loop 30) t1016
theorem t1015_ok : t1015.ok = true := Tree.ok_node (by decide +kernel) t1014_ok t1016_ok
noncomputable def t1012 : Tree := .node t1010 2738107290 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1015
theorem t1012_ok : t1012.ok = true := Tree.ok_node (by decide +kernel) t1010_ok t1015_ok
noncomputable def t1018 : Tree := .node Tree.nil 2738463082 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1018_ok : t1018.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1019 : Tree := .node t1018 2738463130 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1019_ok : t1019.ok = true := Tree.ok_node (by decide +kernel) t1018_ok rfl
noncomputable def t1021 : Tree := .node Tree.nil 2738494618 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 1))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1021_ok : t1021.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1020 : Tree := .node t1019 2738492630 (.app (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [0, 1] (.loop 30) t1021
theorem t1020_ok : t1020.ok = true := Tree.ok_node (by decide +kernel) t1019_ok t1021_ok
noncomputable def t1023 : Tree := .node Tree.nil 2738925270 (.app (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1023_ok : t1023.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1025 : Tree := .node Tree.nil 2738926518 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1025_ok : t1025.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1024 : Tree := .node t1023 2738925274 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t1025
theorem t1024_ok : t1024.ok = true := Tree.ok_node (by decide +kernel) t1023_ok t1025_ok
noncomputable def t1022 : Tree := .node t1020 2738917238 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1024
theorem t1022_ok : t1022.ok = true := Tree.ok_node (by decide +kernel) t1020_ok t1024_ok
noncomputable def t1017 : Tree := .node t1012 2738462838 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [0, 0] (.loop 30) t1022
theorem t1017_ok : t1017.ok = true := Tree.ok_node (by decide +kernel) t1012_ok t1022_ok
noncomputable def t1007 : Tree := .node t998 2738105658 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) t1017
theorem t1007_ok : t1007.ok = true := Tree.ok_node (by decide +kernel) t998_ok t1017_ok
noncomputable def t1027 : Tree := .node Tree.nil 2738928090 (.app (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1027_ok : t1027.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1028 : Tree := .node t1027 2738928246 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1028_ok : t1028.ok = true := Tree.ok_node (by decide +kernel) t1027_ok rfl
noncomputable def t1030 : Tree := .node Tree.nil 2738928442 (.app (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1030_ok : t1030.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1029 : Tree := .node t1028 2738928438 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t1030
theorem t1029_ok : t1029.ok = true := Tree.ok_node (by decide +kernel) t1028_ok t1030_ok
noncomputable def t1032 : Tree := .node Tree.nil 2738933366 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1032_ok : t1032.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1033 : Tree := .node t1032 2738939354 (.app (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1033_ok : t1033.ok = true := Tree.ok_node (by decide +kernel) t1032_ok rfl
noncomputable def t1035 : Tree := .node Tree.nil 2739011994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1035_ok : t1035.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1034 : Tree := .node t1033 2738939510 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1035
theorem t1034_ok : t1034.ok = true := Tree.ok_node (by decide +kernel) t1033_ok t1035_ok
noncomputable def t1031 : Tree := .node t1029 2738932662 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1034
theorem t1031_ok : t1031.ok = true := Tree.ok_node (by decide +kernel) t1029_ok t1034_ok
noncomputable def t1037 : Tree := .node Tree.nil 2739015066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1037_ok : t1037.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1038 : Tree := .node t1037 2739015322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1038_ok : t1038.ok = true := Tree.ok_node (by decide +kernel) t1037_ok rfl
noncomputable def t1040 : Tree := .node Tree.nil 2739018138 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1040_ok : t1040.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1039 : Tree := .node t1038 2739018090 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1040
theorem t1039_ok : t1039.ok = true := Tree.ok_node (by decide +kernel) t1038_ok t1040_ok
noncomputable def t1042 : Tree := .node Tree.nil 2739021466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1042_ok : t1042.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1044 : Tree := .node Tree.nil 2739026394 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1044_ok : t1044.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1043 : Tree := .node t1042 2739023578 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1044
theorem t1043_ok : t1043.ok = true := Tree.ok_node (by decide +kernel) t1042_ok t1044_ok
noncomputable def t1041 : Tree := .node t1039 2739021210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1043
theorem t1041_ok : t1041.ok = true := Tree.ok_node (by decide +kernel) t1039_ok t1043_ok
noncomputable def t1036 : Tree := .node t1031 2739013530 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1041
theorem t1036_ok : t1036.ok = true := Tree.ok_node (by decide +kernel) t1031_ok t1041_ok
noncomputable def t1046 : Tree := .node Tree.nil 2739026746 (.app (.lam (.app (.app (.var 0) (.var 1)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1046_ok : t1046.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1047 : Tree := .node t1046 2739026842 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 2) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1047_ok : t1047.ok = true := Tree.ok_node (by decide +kernel) t1046_ok rfl
noncomputable def t1049 : Tree := .node Tree.nil 2739030426 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1049_ok : t1049.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1048 : Tree := .node t1047 2739027354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1049
theorem t1048_ok : t1048.ok = true := Tree.ok_node (by decide +kernel) t1047_ok t1049_ok
noncomputable def t1051 : Tree := .node Tree.nil 2739031194 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1051_ok : t1051.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1052 : Tree := .node t1051 2739037338 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1052_ok : t1052.ok = true := Tree.ok_node (by decide +kernel) t1051_ok rfl
noncomputable def t1054 : Tree := .node Tree.nil 2739046042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1054_ok : t1054.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1053 : Tree := .node t1052 2739045994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1054
theorem t1053_ok : t1053.ok = true := Tree.ok_node (by decide +kernel) t1052_ok t1054_ok
noncomputable def t1050 : Tree := .node t1048 2739030634 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1053
theorem t1050_ok : t1050.ok = true := Tree.ok_node (by decide +kernel) t1048_ok t1053_ok
noncomputable def t1056 : Tree := .node Tree.nil 2739048154 (.app (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1056_ok : t1056.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1057 : Tree := .node t1056 2739055958 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1057_ok : t1057.ok = true := Tree.ok_node (by decide +kernel) t1056_ok rfl
noncomputable def t1059 : Tree := .node Tree.nil 2739055978 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1059_ok : t1059.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1058 : Tree := .node t1057 2739055962 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t1059
theorem t1058_ok : t1058.ok = true := Tree.ok_node (by decide +kernel) t1057_ok t1059_ok
noncomputable def t1061 : Tree := .node Tree.nil 2739057498 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1061_ok : t1061.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1063 : Tree := .node Tree.nil 2739057882 (.app (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1063_ok : t1063.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1062 : Tree := .node t1061 2739057878 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t1063
theorem t1062_ok : t1062.ok = true := Tree.ok_node (by decide +kernel) t1061_ok t1063_ok
noncomputable def t1060 : Tree := .node t1058 2739057494 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t1062
theorem t1060_ok : t1060.ok = true := Tree.ok_node (by decide +kernel) t1058_ok t1062_ok
noncomputable def t1055 : Tree := .node t1050 2739048150 (.app (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t1060
theorem t1055_ok : t1055.ok = true := Tree.ok_node (by decide +kernel) t1050_ok t1060_ok
noncomputable def t1045 : Tree := .node t1036 2739026742 (.app (.lam (.app (.app (.var 1) (.var 0)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t1055
theorem t1045_ok : t1045.ok = true := Tree.ok_node (by decide +kernel) t1036_ok t1055_ok
noncomputable def t1026 : Tree := .node t1007 2738927222 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1045
theorem t1026_ok : t1026.ok = true := Tree.ok_node (by decide +kernel) t1007_ok t1045_ok
noncomputable def t988 : Tree := .node t950 2737660314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0, 0] (.rcyc [0, 1, 0] [0]) t1026
theorem t988_ok : t988.ok = true := Tree.ok_node (by decide +kernel) t950_ok t1026_ok
noncomputable def t1065 : Tree := .node Tree.nil 2739057974 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1065_ok : t1065.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1066 : Tree := .node t1065 2739057978 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1066_ok : t1066.ok = true := Tree.ok_node (by decide +kernel) t1065_ok rfl
noncomputable def t1068 : Tree := .node Tree.nil 2739058282 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1068_ok : t1068.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1067 : Tree := .node t1066 2739058074 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1068
theorem t1067_ok : t1067.ok = true := Tree.ok_node (by decide +kernel) t1066_ok t1068_ok
noncomputable def t1070 : Tree := .node Tree.nil 2739059114 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1070_ok : t1070.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1071 : Tree := .node t1070 2739059306 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1071_ok : t1071.ok = true := Tree.ok_node (by decide +kernel) t1070_ok rfl
noncomputable def t1073 : Tree := .node Tree.nil 2739063638 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1073_ok : t1073.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1072 : Tree := .node t1071 2739059354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1073
theorem t1072_ok : t1072.ok = true := Tree.ok_node (by decide +kernel) t1071_ok t1073_ok
noncomputable def t1069 : Tree := .node t1067 2739058330 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1072
theorem t1069_ok : t1069.ok = true := Tree.ok_node (by decide +kernel) t1067_ok t1072_ok
noncomputable def t1075 : Tree := .node Tree.nil 2739064022 (.app (.lam (.app (.var 1) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1075_ok : t1075.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1076 : Tree := .node t1075 2739064118 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1076_ok : t1076.ok = true := Tree.ok_node (by decide +kernel) t1075_ok rfl
noncomputable def t1078 : Tree := .node Tree.nil 2739064218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 1) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1078_ok : t1078.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1077 : Tree := .node t1076 2739064122 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t1078
theorem t1077_ok : t1077.ok = true := Tree.ok_node (by decide +kernel) t1076_ok t1078_ok
noncomputable def t1080 : Tree := .node Tree.nil 2739064474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1080_ok : t1080.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1082 : Tree := .node Tree.nil 2739065562 (.app (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1082_ok : t1082.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1081 : Tree := .node t1080 2739065558 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t1082
theorem t1081_ok : t1081.ok = true := Tree.ok_node (by decide +kernel) t1080_ok t1082_ok
noncomputable def t1079 : Tree := .node t1077 2739064426 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1081
theorem t1079_ok : t1079.ok = true := Tree.ok_node (by decide +kernel) t1077_ok t1081_ok
noncomputable def t1074 : Tree := .node t1069 2739063642 (.app (.lam (.app (.var 0) (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) t1079
theorem t1074_ok : t1074.ok = true := Tree.ok_node (by decide +kernel) t1069_ok t1079_ok
noncomputable def t1084 : Tree := .node Tree.nil 2739065654 (.app (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t1084_ok : t1084.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1085 : Tree := .node t1084 2739065658 (.app (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1085_ok : t1085.ok = true := Tree.ok_node (by decide +kernel) t1084_ok rfl
noncomputable def t1087 : Tree := .node Tree.nil 2739067242 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1087_ok : t1087.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1086 : Tree := .node t1085 2739065754 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1087
theorem t1086_ok : t1086.ok = true := Tree.ok_node (by decide +kernel) t1085_ok t1087_ok
noncomputable def t1089 : Tree := .node Tree.nil 2739070378 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1089_ok : t1089.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1090 : Tree := .node t1089 2739070570 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1090_ok : t1090.ok = true := Tree.ok_node (by decide +kernel) t1089_ok rfl
noncomputable def t1092 : Tree := .node Tree.nil 2739071338 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1092_ok : t1092.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1091 : Tree := .node t1090 2739070618 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1092
theorem t1091_ok : t1091.ok = true := Tree.ok_node (by decide +kernel) t1090_ok t1092_ok
noncomputable def t1088 : Tree := .node t1086 2739067290 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1091
theorem t1088_ok : t1088.ok = true := Tree.ok_node (by decide +kernel) t1086_ok t1091_ok
noncomputable def t1094 : Tree := .node Tree.nil 2739085722 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1094_ok : t1094.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1095 : Tree := .node t1094 2739086262 (.app (.lam (.app (.app (.var 1) (.lam (.app (.var 1) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1095_ok : t1095.ok = true := Tree.ok_node (by decide +kernel) t1094_ok rfl
noncomputable def t1097 : Tree := .node Tree.nil 2739088218 (.app (.lam (.app (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1097_ok : t1097.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1096 : Tree := .node t1095 2739088214 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t1097
theorem t1096_ok : t1096.ok = true := Tree.ok_node (by decide +kernel) t1095_ok t1097_ok
noncomputable def t1099 : Tree := .node Tree.nil 2739088694 (.app (.lam (.app (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1099_ok : t1099.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1101 : Tree := .node Tree.nil 2739088794 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1101_ok : t1101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1100 : Tree := .node t1099 2739088698 (.app (.lam (.app (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t1101
theorem t1100_ok : t1100.ok = true := Tree.ok_node (by decide +kernel) t1099_ok t1101_ok
noncomputable def t1098 : Tree := .node t1096 2739088598 (.app (.lam (.app (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t1100
theorem t1098_ok : t1098.ok = true := Tree.ok_node (by decide +kernel) t1096_ok t1100_ok
noncomputable def t1093 : Tree := .node t1088 2739071386 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1098
theorem t1093_ok : t1093.ok = true := Tree.ok_node (by decide +kernel) t1088_ok t1098_ok
noncomputable def t1083 : Tree := .node t1074 2739065578 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t1093
theorem t1083_ok : t1083.ok = true := Tree.ok_node (by decide +kernel) t1074_ok t1093_ok
noncomputable def t1103 : Tree := .node Tree.nil 2739089050 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1103_ok : t1103.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1104 : Tree := .node t1103 2739090134 (.app (.lam (.app (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1104_ok : t1104.ok = true := Tree.ok_node (by decide +kernel) t1103_ok rfl
noncomputable def t1106 : Tree := .node Tree.nil 2739091818 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1106_ok : t1106.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1105 : Tree := .node t1104 2739090330 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1106
theorem t1105_ok : t1105.ok = true := Tree.ok_node (by decide +kernel) t1104_ok t1106_ok
noncomputable def t1108 : Tree := .node Tree.nil 2739114458 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1108_ok : t1108.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1109 : Tree := .node t1108 2739115434 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1109_ok : t1109.ok = true := Tree.ok_node (by decide +kernel) t1108_ok rfl
noncomputable def t1111 : Tree := .node Tree.nil 2739115674 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1111_ok : t1111.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1110 : Tree := .node t1109 2739115626 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1111
theorem t1110_ok : t1110.ok = true := Tree.ok_node (by decide +kernel) t1109_ok t1111_ok
noncomputable def t1107 : Tree := .node t1105 2739091866 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1110
theorem t1107_ok : t1107.ok = true := Tree.ok_node (by decide +kernel) t1105_ok t1110_ok
noncomputable def t1113 : Tree := .node Tree.nil 2739116442 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1113_ok : t1113.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1114 : Tree := .node t1113 2744162842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1114_ok : t1114.ok = true := Tree.ok_node (by decide +kernel) t1113_ok rfl
noncomputable def t1116 : Tree := .node Tree.nil 2744359450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 2))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1116_ok : t1116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1115 : Tree := .node t1114 2744244762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 1)))) [] (.loop 30) t1116
theorem t1115_ok : t1115.ok = true := Tree.ok_node (by decide +kernel) t1114_ok t1116_ok
noncomputable def t1118 : Tree := .node Tree.nil 2744543770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1118_ok : t1118.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1120 : Tree := .node Tree.nil 2744557686 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [0, 0] (.loop 30) Tree.nil
theorem t1120_ok : t1120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1119 : Tree := .node t1118 2744556058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) t1120
theorem t1119_ok : t1119.ok = true := Tree.ok_node (by decide +kernel) t1118_ok t1120_ok
noncomputable def t1117 : Tree := .node t1115 2744494618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 1)))) [] (.loop 30) t1119
theorem t1117_ok : t1117.ok = true := Tree.ok_node (by decide +kernel) t1115_ok t1119_ok
noncomputable def t1112 : Tree := .node t1107 2739116394 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1117
theorem t1112_ok : t1112.ok = true := Tree.ok_node (by decide +kernel) t1107_ok t1117_ok
noncomputable def t1122 : Tree := .node Tree.nil 2744557978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t1122_ok : t1122.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1123 : Tree := .node t1122 2744740378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1123_ok : t1123.ok = true := Tree.ok_node (by decide +kernel) t1122_ok rfl
noncomputable def t1125 : Tree := .node Tree.nil 2744754294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [0, 0] (.loop 30) Tree.nil
theorem t1125_ok : t1125.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1124 : Tree := .node t1123 2744752666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) t1125
theorem t1124_ok : t1124.ok = true := Tree.ok_node (by decide +kernel) t1123_ok t1125_ok
noncomputable def t1127 : Tree := .node Tree.nil 2744754586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1127_ok : t1127.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1128 : Tree := .node t1127 2744766618 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1128_ok : t1128.ok = true := Tree.ok_node (by decide +kernel) t1127_ok rfl
noncomputable def t1130 : Tree := .node Tree.nil 2744780250 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1130_ok : t1130.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1129 : Tree := .node t1128 2744779246 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0, 0] (.loop 30) t1130
theorem t1129_ok : t1129.ok = true := Tree.ok_node (by decide +kernel) t1128_ok t1130_ok
noncomputable def t1126 : Tree := .node t1124 2744754538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [0, 0] (.spine 3 30) t1129
theorem t1126_ok : t1126.ok = true := Tree.ok_node (by decide +kernel) t1124_ok t1129_ok
noncomputable def t1132 : Tree := .node Tree.nil 2744783002 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t1132_ok : t1132.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1133 : Tree := .node t1132 2744783322 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t1133_ok : t1133.ok = true := Tree.ok_node (by decide +kernel) t1132_ok rfl
noncomputable def t1135 : Tree := .node Tree.nil 2744784298 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t1135_ok : t1135.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1134 : Tree := .node t1133 2744783770 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t1135
theorem t1134_ok : t1134.ok = true := Tree.ok_node (by decide +kernel) t1133_ok t1135_ok
noncomputable def t1137 : Tree := .node Tree.nil 2744784538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t1137_ok : t1137.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1139 : Tree := .node Tree.nil 2744785306 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 2 30) Tree.nil
theorem t1139_ok : t1139.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1138 : Tree := .node t1137 2744785258 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 3 30) t1139
theorem t1138_ok : t1138.ok = true := Tree.ok_node (by decide +kernel) t1137_ok t1139_ok
noncomputable def t1136 : Tree := .node t1134 2744784490 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 3 30) t1138
theorem t1136_ok : t1136.ok = true := Tree.ok_node (by decide +kernel) t1134_ok t1138_ok
noncomputable def t1131 : Tree := .node t1126 2744780406 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) t1136
theorem t1131_ok : t1131.ok = true := Tree.ok_node (by decide +kernel) t1126_ok t1136_ok
noncomputable def t1121 : Tree := .node t1112 2744557930 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) t1131
theorem t1121_ok : t1121.ok = true := Tree.ok_node (by decide +kernel) t1112_ok t1131_ok
noncomputable def t1102 : Tree := .node t1083 2739089002 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1121
theorem t1102_ok : t1102.ok = true := Tree.ok_node (by decide +kernel) t1083_ok t1121_ok
noncomputable def t1141 : Tree := .node Tree.nil 2760436250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1141_ok : t1141.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1142 : Tree := .node t1141 2760481306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1142_ok : t1142.ok = true := Tree.ok_node (by decide +kernel) t1141_ok rfl
noncomputable def t1144 : Tree := .node Tree.nil 2760677914 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1144_ok : t1144.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1143 : Tree := .node t1142 2760534554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t1144
theorem t1143_ok : t1143.ok = true := Tree.ok_node (by decide +kernel) t1142_ok t1144_ok
noncomputable def t1146 : Tree := .node Tree.nil 2760706458 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1146_ok : t1146.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1147 : Tree := .node t1146 2760706666 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1147_ok : t1147.ok = true := Tree.ok_node (by decide +kernel) t1146_ok rfl
noncomputable def t1149 : Tree := .node Tree.nil 2761497114 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1149_ok : t1149.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1148 : Tree := .node t1147 2760707226 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1149
theorem t1148_ok : t1148.ok = true := Tree.ok_node (by decide +kernel) t1147_ok t1149_ok
noncomputable def t1145 : Tree := .node t1143 2760691866 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1148
theorem t1145_ok : t1145.ok = true := Tree.ok_node (by decide +kernel) t1143_ok t1148_ok
noncomputable def t1151 : Tree := .node Tree.nil 2789513754 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t1151_ok : t1151.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1152 : Tree := .node t1151 2789639322 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t1152_ok : t1152.ok = true := Tree.ok_node (by decide +kernel) t1151_ok rfl
noncomputable def t1154 : Tree := .node Tree.nil 2825460250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1154_ok : t1154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1153 : Tree := .node t1152 2789808666 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.var 1))) [] (.loop 30) t1154
theorem t1153_ok : t1153.ok = true := Tree.ok_node (by decide +kernel) t1152_ok t1154_ok
noncomputable def t1156 : Tree := .node Tree.nil 2904741402 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.app (.var 0) (.var 0))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t1156_ok : t1156.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1158 : Tree := .node Tree.nil 2986923546 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1158_ok : t1158.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1157 : Tree := .node t1156 2904791578 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.app (.var 0) (.var 0))) [] (.spine 1 30) t1158
theorem t1157_ok : t1157.ok = true := Tree.ok_node (by decide +kernel) t1156_ok t1158_ok
noncomputable def t1155 : Tree := .node t1153 2832257178 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1157
theorem t1155_ok : t1155.ok = true := Tree.ok_node (by decide +kernel) t1153_ok t1157_ok
noncomputable def t1150 : Tree := .node t1145 2789501466 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.var 1))) [] (.loop 30) t1155
theorem t1150_ok : t1150.ok = true := Tree.ok_node (by decide +kernel) t1145_ok t1155_ok
noncomputable def t1160 : Tree := .node Tree.nil 2987292186 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1160_ok : t1160.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1161 : Tree := .node t1160 2987311830 (.app (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [0, 0, 1] (.loop 30) Tree.nil
theorem t1161_ok : t1161.ok = true := Tree.ok_node (by decide +kernel) t1160_ok rfl
noncomputable def t1163 : Tree := .node Tree.nil 2987989530 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1163_ok : t1163.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1162 : Tree := .node t1161 2987312026 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t1163
theorem t1162_ok : t1162.ok = true := Tree.ok_node (by decide +kernel) t1161_ok t1163_ok
noncomputable def t1165 : Tree := .node Tree.nil 2988684826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0, 0] [1]) Tree.nil
theorem t1165_ok : t1165.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1166 : Tree := .node t1165 2989184538 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) Tree.nil
theorem t1166_ok : t1166.ok = true := Tree.ok_node (by decide +kernel) t1165_ok rfl
noncomputable def t1168 : Tree := .node Tree.nil 2989282842 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t1168_ok : t1168.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1167 : Tree := .node t1166 2989185562 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) (.var 0)) [0, 0, 0, 0] (.rcyc [0, 1, 0, 0] [0]) t1168
theorem t1167_ok : t1167.ok = true := Tree.ok_node (by decide +kernel) t1166_ok t1168_ok
noncomputable def t1164 : Tree := .node t1162 2988546586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) (.var 0)) [] (.loop 30) t1167
theorem t1164_ok : t1164.ok = true := Tree.ok_node (by decide +kernel) t1162_ok t1167_ok
noncomputable def t1170 : Tree := .node Tree.nil 2989308442 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t1170_ok : t1170.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1171 : Tree := .node t1170 2989310678 (.app (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 1] (.loop 30) Tree.nil
theorem t1171_ok : t1171.ok = true := Tree.ok_node (by decide +kernel) t1170_ok rfl
noncomputable def t1173 : Tree := .node Tree.nil 2989318262 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0] (.rcyc [0, 1] [0]) Tree.nil
theorem t1173_ok : t1173.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1172 : Tree := .node t1171 2989310874 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) t1173
theorem t1172_ok : t1172.ok = true := Tree.ok_node (by decide +kernel) t1171_ok t1173_ok
noncomputable def t1175 : Tree := .node Tree.nil 2989318554 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t1175_ok : t1175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1177 : Tree := .node Tree.nil 2989386266 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1177_ok : t1177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1176 : Tree := .node t1175 2989333018 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) (.var 0)) [] (.spine 1 30) t1177
theorem t1176_ok : t1176.ok = true := Tree.ok_node (by decide +kernel) t1175_ok t1177_ok
noncomputable def t1174 : Tree := .node t1172 2989318506 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) t1176
theorem t1174_ok : t1174.ok = true := Tree.ok_node (by decide +kernel) t1172_ok t1176_ok
noncomputable def t1169 : Tree := .node t1164 2989307418 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) t1174
theorem t1169_ok : t1169.ok = true := Tree.ok_node (by decide +kernel) t1164_ok t1174_ok
noncomputable def t1159 : Tree := .node t1150 2987111962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) (.var 0)) [] (.loop 30) t1169
theorem t1159_ok : t1159.ok = true := Tree.ok_node (by decide +kernel) t1150_ok t1169_ok
noncomputable def t1179 : Tree := .node Tree.nil 2989641882 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1179_ok : t1179.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1180 : Tree := .node t1179 2989676058 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) (.var 0)) [0, 0, 0] (.rcyc [0, 1, 0] [0]) Tree.nil
theorem t1180_ok : t1180.ok = true := Tree.ok_node (by decide +kernel) t1179_ok rfl
noncomputable def t1182 : Tree := .node Tree.nil 2989704090 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1182_ok : t1182.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1181 : Tree := .node t1180 2989703894 (.app (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [0, 0, 1] (.loop 30) t1182
theorem t1181_ok : t1181.ok = true := Tree.ok_node (by decide +kernel) t1180_ok t1182_ok
noncomputable def t1184 : Tree := .node Tree.nil 2989755318 (.app (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1184_ok : t1184.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1185 : Tree := .node t1184 2989756022 (.app (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1185_ok : t1185.ok = true := Tree.ok_node (by decide +kernel) t1184_ok rfl
noncomputable def t1187 : Tree := .node Tree.nil 2989763414 (.app (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 1] (.loop 30) Tree.nil
theorem t1187_ok : t1187.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1186 : Tree := .node t1185 2989760922 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t1187
theorem t1186_ok : t1186.ok = true := Tree.ok_node (by decide +kernel) t1185_ok t1187_ok
noncomputable def t1183 : Tree := .node t1181 2989726234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) (.var 0)) [] (.loop 30) t1186
theorem t1183_ok : t1183.ok = true := Tree.ok_node (by decide +kernel) t1181_ok t1186_ok
noncomputable def t1189 : Tree := .node Tree.nil 2989763798 (.app (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 1] (.loop 30) Tree.nil
theorem t1189_ok : t1189.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1190 : Tree := .node t1189 2989763894 (.app (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 1] (.loop 30) Tree.nil
theorem t1190_ok : t1190.ok = true := Tree.ok_node (by decide +kernel) t1189_ok rfl
noncomputable def t1192 : Tree := .node Tree.nil 2989763994 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1192_ok : t1192.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1191 : Tree := .node t1190 2989763898 (.app (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 0, 1] (.loop 30) t1192
theorem t1191_ok : t1191.ok = true := Tree.ok_node (by decide +kernel) t1190_ok t1192_ok
noncomputable def t1194 : Tree := .node Tree.nil 2989764250 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1194_ok : t1194.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1196 : Tree := .node Tree.nil 2989765530 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1196_ok : t1196.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1195 : Tree := .node t1194 2989765334 (.app (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 0, 1] (.loop 30) t1196
theorem t1195_ok : t1195.ok = true := Tree.ok_node (by decide +kernel) t1194_ok t1196_ok
noncomputable def t1193 : Tree := .node t1191 2989764202 (.app (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t1195
theorem t1193_ok : t1193.ok = true := Tree.ok_node (by decide +kernel) t1191_ok t1195_ok
noncomputable def t1188 : Tree := .node t1183 2989763418 (.app (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [0, 0, 0, 0, 1] (.loop 30) t1193
theorem t1188_ok : t1188.ok = true := Tree.ok_node (by decide +kernel) t1183_ok t1193_ok
noncomputable def t1198 : Tree := .node Tree.nil 2989767066 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1198_ok : t1198.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1199 : Tree := .node t1198 2990107162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) (.var 0)) [] (.spine 1 30) Tree.nil
theorem t1199_ok : t1199.ok = true := Tree.ok_node (by decide +kernel) t1198_ok rfl
noncomputable def t1201 : Tree := .node Tree.nil 2990121078 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t1201_ok : t1201.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1200 : Tree := .node t1199 2990119450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) (.var 0)) [] (.spine 1 30) t1201
theorem t1200_ok : t1200.ok = true := Tree.ok_node (by decide +kernel) t1199_ok t1201_ok
noncomputable def t1203 : Tree := .node Tree.nil 2990121370 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [0] (.spine 2 30) Tree.nil
theorem t1203_ok : t1203.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1204 : Tree := .node t1203 3005404698 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) (.var 0)) [0, 0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t1204_ok : t1204.ok = true := Tree.ok_node (by decide +kernel) t1203_ok rfl
noncomputable def t1206 : Tree := .node Tree.nil 5369305626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1206_ok : t1206.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1205 : Tree := .node t1204 3005454874 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) (.var 0)) [] (.loop 30) t1206
theorem t1205_ok : t1205.ok = true := Tree.ok_node (by decide +kernel) t1204_ok t1206_ok
noncomputable def t1202 : Tree := .node t1200 2990121322 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [0, 0] (.spine 3 30) t1205
theorem t1202_ok : t1202.ok = true := Tree.ok_node (by decide +kernel) t1200_ok t1205_ok
noncomputable def t1208 : Tree := .node Tree.nil 5373554202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1208_ok : t1208.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1209 : Tree := .node t1208 5374930458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.app (.var 2) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1209_ok : t1209.ok = true := Tree.ok_node (by decide +kernel) t1208_ok rfl
noncomputable def t1211 : Tree := .node Tree.nil 5376270746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1211_ok : t1211.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1210 : Tree := .node t1209 5375597082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1211
theorem t1210_ok : t1210.ok = true := Tree.ok_node (by decide +kernel) t1209_ok t1211_ok
noncomputable def t1213 : Tree := .node Tree.nil 5376699930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t1213_ok : t1213.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1215 : Tree := .node Tree.nil 5378176538 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1215_ok : t1215.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1214 : Tree := .node t1213 5376803994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t1215
theorem t1214_ok : t1214.ok = true := Tree.ok_node (by decide +kernel) t1213_ok t1215_ok
noncomputable def t1212 : Tree := .node t1210 5376448154 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t1214
theorem t1212_ok : t1212.ok = true := Tree.ok_node (by decide +kernel) t1210_ok t1214_ok
noncomputable def t1207 : Tree := .node t1202 5372451354 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 2)))))) [] (.loop 30) t1212
theorem t1207_ok : t1207.ok = true := Tree.ok_node (by decide +kernel) t1202_ok t1212_ok
noncomputable def t1197 : Tree := .node t1188 2989767018 (.app (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t1207
theorem t1197_ok : t1197.ok = true := Tree.ok_node (by decide +kernel) t1188_ok t1207_ok
noncomputable def t1178 : Tree := .node t1159 2989398554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) (.var 0)) [] (.spine 1 30) t1197
theorem t1178_ok : t1178.ok = true := Tree.ok_node (by decide +kernel) t1159_ok t1197_ok
noncomputable def t1140 : Tree := .node t1102 2760432154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t1178
theorem t1140_ok : t1140.ok = true := Tree.ok_node (by decide +kernel) t1102_ok t1178_ok
noncomputable def t1064 : Tree := .node t988 2739057898 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) t1140
theorem t1064_ok : t1064.ok = true := Tree.ok_node (by decide +kernel) t988_ok t1140_ok
noncomputable def t912 : Tree := .node t760 2731754198 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t1064
theorem t912_ok : t912.ok = true := Tree.ok_node (by decide +kernel) t760_ok t1064_ok
noncomputable def t608 : Tree := .node t304 1369519002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t912
theorem t608_ok : t608.ok = true := Tree.ok_node (by decide +kernel) t304_ok t912_ok
noncomputable def t1217 : Tree := .node Tree.nil 5378251290 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.spine 1 30) Tree.nil
theorem t1217_ok : t1217.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1218 : Tree := .node t1217 5378253162 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1218_ok : t1218.ok = true := Tree.ok_node (by decide +kernel) t1217_ok rfl
noncomputable def t1220 : Tree := .node Tree.nil 5385647642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1220_ok : t1220.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1219 : Tree := .node t1218 5378253210 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t1220
theorem t1219_ok : t1219.ok = true := Tree.ok_node (by decide +kernel) t1218_ok t1220_ok
noncomputable def t1222 : Tree := .node Tree.nil 5386974746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.rcyc [0, 1] [0, 0]) Tree.nil
theorem t1222_ok : t1222.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1223 : Tree := .node t1222 5387196954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1223_ok : t1223.ok = true := Tree.ok_node (by decide +kernel) t1222_ok rfl
noncomputable def t1225 : Tree := .node Tree.nil 5387376154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t1225_ok : t1225.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1224 : Tree := .node t1223 5387220506 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1225
theorem t1224_ok : t1224.ok = true := Tree.ok_node (by decide +kernel) t1223_ok t1225_ok
noncomputable def t1221 : Tree := .node t1219 5386434074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 2))))))) [] (.loop 30) t1224
theorem t1221_ok : t1221.ok = true := Tree.ok_node (by decide +kernel) t1219_ok t1224_ok
noncomputable def t1227 : Tree := .node Tree.nil 5388006938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1227_ok : t1227.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1228 : Tree := .node t1227 5388066934 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1228_ok : t1228.ok = true := Tree.ok_node (by decide +kernel) t1227_ok rfl
noncomputable def t1230 : Tree := .node Tree.nil 5388067226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1230_ok : t1230.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1229 : Tree := .node t1228 5388067178 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t1230
theorem t1229_ok : t1229.ok = true := Tree.ok_node (by decide +kernel) t1228_ok t1230_ok
noncomputable def t1232 : Tree := .node Tree.nil 5390120474 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1232_ok : t1232.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1233 : Tree := .node t1232 5390326298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1233_ok : t1233.ok = true := Tree.ok_node (by decide +kernel) t1232_ok rfl
noncomputable def t1235 : Tree := .node Tree.nil 5391627802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1235_ok : t1235.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1234 : Tree := .node t1233 5390366234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) t1235
theorem t1234_ok : t1234.ok = true := Tree.ok_node (by decide +kernel) t1233_ok t1235_ok
noncomputable def t1231 : Tree := .node t1229 5388179994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t1234
theorem t1231_ok : t1231.ok = true := Tree.ok_node (by decide +kernel) t1229_ok t1234_ok
noncomputable def t1226 : Tree := .node t1221 5387967002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.lam (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] []) t1231
theorem t1226_ok : t1226.ok = true := Tree.ok_node (by decide +kernel) t1221_ok t1231_ok
noncomputable def t1237 : Tree := .node Tree.nil 5392438938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1237_ok : t1237.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1238 : Tree := .node t1237 5393069594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1238_ok : t1238.ok = true := Tree.ok_node (by decide +kernel) t1237_ok rfl
noncomputable def t1240 : Tree := .node Tree.nil 5393238554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1240_ok : t1240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1239 : Tree := .node t1238 5393226266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 1) (.var 1)))))) [] (.loop 30) t1240
theorem t1239_ok : t1239.ok = true := Tree.ok_node (by decide +kernel) t1238_ok t1240_ok
noncomputable def t1242 : Tree := .node Tree.nil 5393253530 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1242_ok : t1242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1243 : Tree := .node t1242 5394964890 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1243_ok : t1243.ok = true := Tree.ok_node (by decide +kernel) t1242_ok rfl
noncomputable def t1245 : Tree := .node Tree.nil 5395088970 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1245_ok : t1245.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1244 : Tree := .node t1243 5395084826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t1245
theorem t1244_ok : t1244.ok = true := Tree.ok_node (by decide +kernel) t1243_ok t1245_ok
noncomputable def t1241 : Tree := .node t1239 5393249818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 1)))))) [] (.loop 30) t1244
theorem t1241_ok : t1241.ok = true := Tree.ok_node (by decide +kernel) t1239_ok t1244_ok
noncomputable def t1247 : Tree := .node Tree.nil 5395358106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1247_ok : t1247.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1248 : Tree := .node t1247 5395554714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1248_ok : t1248.ok = true := Tree.ok_node (by decide +kernel) t1247_ok rfl
noncomputable def t1250 : Tree := .node Tree.nil 5395584666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1250_ok : t1250.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1249 : Tree := .node t1248 5395580726 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1250
theorem t1249_ok : t1249.ok = true := Tree.ok_node (by decide +kernel) t1248_ok t1250_ok
noncomputable def t1252 : Tree := .node Tree.nil 5395585386 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1252_ok : t1252.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1254 : Tree := .node Tree.nil 5395778714 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1254_ok : t1254.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1253 : Tree := .node t1252 5395585434 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1254
theorem t1253_ok : t1253.ok = true := Tree.ok_node (by decide +kernel) t1252_ok t1254_ok
noncomputable def t1251 : Tree := .node t1249 5395585290 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1253
theorem t1251_ok : t1251.ok = true := Tree.ok_node (by decide +kernel) t1249_ok t1253_ok
noncomputable def t1246 : Tree := .node t1241 5395161498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0))))) [] (.reg [(1, (.lam (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.lam (.ref 1))) (.var 0))) (.ref 1))), (2, (.lam (.ref 1))), (0, (.app (.app (.ref 1) (.ref 2)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.lam (.ref 2))) (.var 0))) (.ref 1))), (2, (.lam (.ref 2)))] [] 0) t1251
theorem t1246_ok : t1246.ok = true := Tree.ok_node (by decide +kernel) t1241_ok t1251_ok
noncomputable def t1236 : Tree := .node t1226 5392408986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1246
theorem t1236_ok : t1236.ok = true := Tree.ok_node (by decide +kernel) t1226_ok t1246_ok
noncomputable def t1256 : Tree := .node Tree.nil 5395995446 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1256_ok : t1256.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1257 : Tree := .node t1256 5396054682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1257_ok : t1257.ok = true := Tree.ok_node (by decide +kernel) t1256_ok rfl
noncomputable def t1259 : Tree := .node Tree.nil 5396060826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1259_ok : t1259.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1258 : Tree := .node t1257 5396056650 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1259
theorem t1258_ok : t1258.ok = true := Tree.ok_node (by decide +kernel) t1257_ok t1259_ok
noncomputable def t1261 : Tree := .node Tree.nil 5396064522 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1261_ok : t1261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1262 : Tree := .node t1261 5396064618 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1262_ok : t1262.ok = true := Tree.ok_node (by decide +kernel) t1261_ok rfl
noncomputable def t1264 : Tree := .node Tree.nil 5396076186 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1264_ok : t1264.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1263 : Tree := .node t1262 5396064666 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1264
theorem t1263_ok : t1263.ok = true := Tree.ok_node (by decide +kernel) t1262_ok t1264_ok
noncomputable def t1260 : Tree := .node t1258 5396063898 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1263
theorem t1260_ok : t1260.ok = true := Tree.ok_node (by decide +kernel) t1258_ok t1263_ok
noncomputable def t1266 : Tree := .node Tree.nil 5398704282 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1266_ok : t1266.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1267 : Tree := .node t1266 5398836762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1267_ok : t1267.ok = true := Tree.ok_node (by decide +kernel) t1266_ok rfl
noncomputable def t1269 : Tree := .node Tree.nil 5399646838 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1269_ok : t1269.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1268 : Tree := .node t1267 5399016986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 1))))) [] (.loop 30) t1269
theorem t1268_ok : t1268.ok = true := Tree.ok_node (by decide +kernel) t1267_ok t1269_ok
noncomputable def t1271 : Tree := .node Tree.nil 5399659418 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1271_ok : t1271.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1273 : Tree := .node Tree.nil 5399660906 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1273_ok : t1273.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1272 : Tree := .node t1271 5399660186 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1273
theorem t1272_ok : t1272.ok = true := Tree.ok_node (by decide +kernel) t1271_ok t1273_ok
noncomputable def t1270 : Tree := .node t1268 5399658650 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1272
theorem t1270_ok : t1270.ok = true := Tree.ok_node (by decide +kernel) t1268_ok t1272_ok
noncomputable def t1265 : Tree := .node t1260 5398648346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.var 1))))) [] (.loop 30) t1270
theorem t1265_ok : t1265.ok = true := Tree.ok_node (by decide +kernel) t1260_ok t1270_ok
noncomputable def t1275 : Tree := .node Tree.nil 5399663018 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1275_ok : t1275.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1276 : Tree := .node t1275 5399663210 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1276_ok : t1276.ok = true := Tree.ok_node (by decide +kernel) t1275_ok rfl
noncomputable def t1278 : Tree := .node Tree.nil 5399667818 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1278_ok : t1278.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1277 : Tree := .node t1276 5399663258 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1278
theorem t1277_ok : t1277.ok = true := Tree.ok_node (by decide +kernel) t1276_ok t1278_ok
noncomputable def t1280 : Tree := .node Tree.nil 5399714330 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1280_ok : t1280.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1281 : Tree := .node t1280 5406747162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t1281_ok : t1281.ok = true := Tree.ok_node (by decide +kernel) t1280_ok rfl
noncomputable def t1283 : Tree := .node Tree.nil 5406885018 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t1283_ok : t1283.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1282 : Tree := .node t1281 5406759450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t1283
theorem t1282_ok : t1282.ok = true := Tree.ok_node (by decide +kernel) t1281_ok t1283_ok
noncomputable def t1279 : Tree := .node t1277 5399667866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1282
theorem t1279_ok : t1279.ok = true := Tree.ok_node (by decide +kernel) t1277_ok t1282_ok
noncomputable def t1285 : Tree := .node Tree.nil 5435857434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 0))))))))) [] (.loop 30) Tree.nil
theorem t1285_ok : t1285.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1286 : Tree := .node t1285 5436054042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t1286_ok : t1286.ok = true := Tree.ok_node (by decide +kernel) t1285_ok rfl
noncomputable def t1288 : Tree := .node Tree.nil 5436324378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t1288_ok : t1288.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1287 : Tree := .node t1286 5436250650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t1288
theorem t1287_ok : t1287.ok = true := Tree.ok_node (by decide +kernel) t1286_ok t1288_ok
noncomputable def t1290 : Tree := .node Tree.nil 5436447258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1290_ok : t1290.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1292 : Tree := .node Tree.nil 5436449130 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1292_ok : t1292.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1291 : Tree := .node t1290 5436448886 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0, 0] (.loop 30) t1292
theorem t1291_ok : t1291.ok = true := Tree.ok_node (by decide +kernel) t1290_ok t1292_ok
noncomputable def t1289 : Tree := .node t1287 5436434970 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) t1291
theorem t1289_ok : t1289.ok = true := Tree.ok_node (by decide +kernel) t1287_ok t1291_ok
noncomputable def t1284 : Tree := .node t1279 5407054362 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.lam (.var 0)))) [] (.loop 30) t1289
theorem t1284_ok : t1284.ok = true := Tree.ok_node (by decide +kernel) t1279_ok t1289_ok
noncomputable def t1274 : Tree := .node t1265 5399660954 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1284
theorem t1274_ok : t1274.ok = true := Tree.ok_node (by decide +kernel) t1265_ok t1284_ok
noncomputable def t1255 : Tree := .node t1236 5395809434 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t1274
theorem t1255_ok : t1255.ok = true := Tree.ok_node (by decide +kernel) t1236_ok t1274_ok
noncomputable def t1294 : Tree := .node Tree.nil 5437037082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1294_ok : t1294.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1295 : Tree := .node t1294 5437352474 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))))) [0, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1295_ok : t1295.ok = true := Tree.ok_node (by decide +kernel) t1294_ok rfl
noncomputable def t1297 : Tree := .node Tree.nil 5437626906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1297_ok : t1297.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1296 : Tree := .node t1295 5437512218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))))) [] (.loop 30) t1297
theorem t1296_ok : t1296.ok = true := Tree.ok_node (by decide +kernel) t1295_ok t1297_ok
noncomputable def t1299 : Tree := .node Tree.nil 5437759606 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1299_ok : t1299.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1300 : Tree := .node t1299 5437759850 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1300_ok : t1300.ok = true := Tree.ok_node (by decide +kernel) t1299_ok rfl
noncomputable def t1302 : Tree := .node Tree.nil 5437823514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1302_ok : t1302.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1301 : Tree := .node t1300 5437759898 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t1302
theorem t1301_ok : t1301.ok = true := Tree.ok_node (by decide +kernel) t1300_ok t1302_ok
noncomputable def t1298 : Tree := .node t1296 5437757978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t1301
theorem t1298_ok : t1298.ok = true := Tree.ok_node (by decide +kernel) t1296_ok t1301_ok
noncomputable def t1304 : Tree := .node Tree.nil 5438216730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1304_ok : t1304.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1305 : Tree := .node t1304 5438342298 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1305_ok : t1305.ok = true := Tree.ok_node (by decide +kernel) t1304_ok rfl
noncomputable def t1307 : Tree := .node Tree.nil 5439580698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t1307_ok : t1307.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1306 : Tree := .node t1305 5438511642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.var 0)))))) [] (.loop 30) t1307
theorem t1306_ok : t1306.ok = true := Tree.ok_node (by decide +kernel) t1305_ok t1307_ok
noncomputable def t1309 : Tree := .node Tree.nil 5439594614 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0, 0] (.loop 30) Tree.nil
theorem t1309_ok : t1309.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1311 : Tree := .node Tree.nil 5439594906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0] (.spine 1 30) Tree.nil
theorem t1311_ok : t1311.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1310 : Tree := .node t1309 5439594858 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0, 0] (.spine 2 30) t1311
theorem t1310_ok : t1310.ok = true := Tree.ok_node (by decide +kernel) t1309_ok t1311_ok
noncomputable def t1308 : Tree := .node t1306 5439592986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) t1310
theorem t1308_ok : t1308.ok = true := Tree.ok_node (by decide +kernel) t1306_ok t1310_ok
noncomputable def t1303 : Tree := .node t1298 5438204442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))))) [] (.loop 30) t1308
theorem t1303_ok : t1303.ok = true := Tree.ok_node (by decide +kernel) t1298_ok t1308_ok
noncomputable def t1313 : Tree := .node Tree.nil 5440182810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1313_ok : t1313.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1314 : Tree := .node t1313 5440461338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 0)))))))) [] (.sloop 1 16) Tree.nil
theorem t1314_ok : t1314.ok = true := Tree.ok_node (by decide +kernel) t1313_ok rfl
noncomputable def t1316 : Tree := .node Tree.nil 5440494106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1316_ok : t1316.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1315 : Tree := .node t1314 5440465434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 0)))))))) [] (.sloop 1 16) t1316
theorem t1315_ok : t1315.ok = true := Tree.ok_node (by decide +kernel) t1314_ok t1316_ok
noncomputable def t1318 : Tree := .node Tree.nil 5440514586 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t1318_ok : t1318.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1319 : Tree := .node t1318 5440657946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1319_ok : t1319.ok = true := Tree.ok_node (by decide +kernel) t1318_ok rfl
noncomputable def t1321 : Tree := .node Tree.nil 5440858650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1321_ok : t1321.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1320 : Tree := .node t1319 5440854554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 1))))))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.lam (.var 1)))))] [] 0) t1321
theorem t1320_ok : t1320.ok = true := Tree.ok_node (by decide +kernel) t1319_ok t1321_ok
noncomputable def t1317 : Tree := .node t1315 5440498202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) t1320
theorem t1317_ok : t1317.ok = true := Tree.ok_node (by decide +kernel) t1315_ok t1320_ok
noncomputable def t1323 : Tree := .node Tree.nil 5440956954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t1323_ok : t1323.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1324 : Tree := .node t1323 5440969242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1324_ok : t1324.ok = true := Tree.ok_node (by decide +kernel) t1323_ok rfl
noncomputable def t1326 : Tree := .node Tree.nil 5441284634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.lam (.var 1)))))))) [] (.sloop 1 16) Tree.nil
theorem t1326_ok : t1326.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1325 : Tree := .node t1324 5441280538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 1)))))))) [] (.sloop 1 16) t1326
theorem t1325_ok : t1325.ok = true := Tree.ok_node (by decide +kernel) t1324_ok t1326_ok
noncomputable def t1328 : Tree := .node Tree.nil 5441497626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1328_ok : t1328.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1330 : Tree := .node Tree.nil 5441743386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1330_ok : t1330.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1329 : Tree := .node t1328 5441694234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))))) [] (.loop 30) t1330
theorem t1329_ok : t1329.ok = true := Tree.ok_node (by decide +kernel) t1328_ok t1330_ok
noncomputable def t1327 : Tree := .node t1325 5441301018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 2)))))))) [] (.sloop 1 16) t1329
theorem t1327_ok : t1327.ok = true := Tree.ok_node (by decide +kernel) t1325_ok t1329_ok
noncomputable def t1322 : Tree := .node t1317 5440903706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 1))))))) [] (.loop 30) t1327
theorem t1322_ok : t1322.ok = true := Tree.ok_node (by decide +kernel) t1317_ok t1327_ok
noncomputable def t1312 : Tree := .node t1303 5440170522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))))) [] (.loop 30) t1322
theorem t1312_ok : t1312.ok = true := Tree.ok_node (by decide +kernel) t1303_ok t1322_ok
noncomputable def t1332 : Tree := .node Tree.nil 5441757302 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0] (.loop 30) Tree.nil
theorem t1332_ok : t1332.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1333 : Tree := .node t1332 5441757546 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1333_ok : t1333.ok = true := Tree.ok_node (by decide +kernel) t1332_ok rfl
noncomputable def t1335 : Tree := .node Tree.nil 5442427418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1335_ok : t1335.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1334 : Tree := .node t1333 5441757594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [0] (.spine 1 30) t1335
theorem t1334_ok : t1334.ok = true := Tree.ok_node (by decide +kernel) t1333_ok t1335_ok
noncomputable def t1337 : Tree := .node Tree.nil 5442480666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1337_ok : t1337.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1338 : Tree := .node t1337 5442529818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1338_ok : t1338.ok = true := Tree.ok_node (by decide +kernel) t1337_ok rfl
noncomputable def t1340 : Tree := .node Tree.nil 5442543734 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t1340_ok : t1340.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1339 : Tree := .node t1338 5442542106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t1340
theorem t1339_ok : t1339.ok = true := Tree.ok_node (by decide +kernel) t1338_ok t1340_ok
noncomputable def t1336 : Tree := .node t1334 5442431514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0)))))) [] (.loop 30) t1339
theorem t1336_ok : t1336.ok = true := Tree.ok_node (by decide +kernel) t1334_ok t1339_ok
noncomputable def t1342 : Tree := .node Tree.nil 5442544026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1342_ok : t1342.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1343 : Tree := .node t1342 5442701850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1343_ok : t1343.ok = true := Tree.ok_node (by decide +kernel) t1342_ok rfl
noncomputable def t1345 : Tree := .node Tree.nil 5442738714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1345_ok : t1345.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1344 : Tree := .node t1343 5442726426 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1345
theorem t1344_ok : t1344.ok = true := Tree.ok_node (by decide +kernel) t1343_ok t1345_ok
noncomputable def t1347 : Tree := .node Tree.nil 5442740586 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1347_ok : t1347.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1349 : Tree := .node Tree.nil 5442765294 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1349_ok : t1349.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1348 : Tree := .node t1347 5442740634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t1349
theorem t1348_ok : t1348.ok = true := Tree.ok_node (by decide +kernel) t1347_ok t1349_ok
noncomputable def t1346 : Tree := .node t1344 5442740342 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) t1348
theorem t1346_ok : t1346.ok = true := Tree.ok_node (by decide +kernel) t1344_ok t1348_ok
noncomputable def t1341 : Tree := .node t1336 5442543978 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t1346
theorem t1341_ok : t1341.ok = true := Tree.ok_node (by decide +kernel) t1336_ok t1346_ok
noncomputable def t1351 : Tree := .node Tree.nil 5442766454 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1351_ok : t1351.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1352 : Tree := .node t1351 5442769050 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1352_ok : t1352.ok = true := Tree.ok_node (by decide +kernel) t1351_ok rfl
noncomputable def t1354 : Tree := .node Tree.nil 5442770346 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1354_ok : t1354.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1353 : Tree := .node t1352 5442769370 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1354
theorem t1353_ok : t1353.ok = true := Tree.ok_node (by decide +kernel) t1352_ok t1354_ok
noncomputable def t1356 : Tree := .node Tree.nil 5442770586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1356_ok : t1356.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1357 : Tree := .node t1356 5442771306 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1357_ok : t1357.ok = true := Tree.ok_node (by decide +kernel) t1356_ok rfl
noncomputable def t1359 : Tree := .node Tree.nil 5442935322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1359_ok : t1359.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1358 : Tree := .node t1357 5442771354 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1359
theorem t1358_ok : t1358.ok = true := Tree.ok_node (by decide +kernel) t1357_ok t1359_ok
noncomputable def t1355 : Tree := .node t1353 5442770538 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1358
theorem t1355_ok : t1355.ok = true := Tree.ok_node (by decide +kernel) t1353_ok t1358_ok
noncomputable def t1361 : Tree := .node Tree.nil 5442963674 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1361_ok : t1361.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1362 : Tree := .node t1361 5442963690 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1362_ok : t1362.ok = true := Tree.ok_node (by decide +kernel) t1361_ok rfl
noncomputable def t1364 : Tree := .node Tree.nil 5442964074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1364_ok : t1364.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1363 : Tree := .node t1362 5442963866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t1364
theorem t1363_ok : t1363.ok = true := Tree.ok_node (by decide +kernel) t1362_ok t1364_ok
noncomputable def t1366 : Tree := .node Tree.nil 5443316250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1366_ok : t1366.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1368 : Tree := .node Tree.nil 5443473562 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.reg [(1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.ref 1))), (2, (.lam (.ref 1))), (0, (.app (.ref 1) (.ref 2))), (3, (.lam (.app (.var 0) (.ref 2)))), (0, (.app (.app (.ref 2) (.ref 2)) (.ref 3))), (0, (.app (.ref 1) (.ref 3))), (3, (.lam (.app (.var 0) (.ref 3)))), (0, (.app (.app (.ref 3) (.ref 3)) (.ref 3))), (0, (.app (.app (.ref 3) (.ref 2)) (.ref 3))), (0, (.app (.app (.ref 2) (.ref 3)) (.ref 3)))] [] 0) Tree.nil
theorem t1368_ok : t1368.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1367 : Tree := .node t1366 5443459610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1368
theorem t1367_ok : t1367.ok = true := Tree.ok_node (by decide +kernel) t1366_ok t1368_ok
noncomputable def t1365 : Tree := .node t1363 5442964634 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) t1367
theorem t1365_ok : t1365.ok = true := Tree.ok_node (by decide +kernel) t1363_ok t1367_ok
noncomputable def t1360 : Tree := .node t1355 5442949274 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) t1365
theorem t1360_ok : t1360.ok = true := Tree.ok_node (by decide +kernel) t1355_ok t1365_ok
noncomputable def t1350 : Tree := .node t1341 5442766298 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [0, 0, 1] (.loop 30) t1360
theorem t1350_ok : t1350.ok = true := Tree.ok_node (by decide +kernel) t1341_ok t1360_ok
noncomputable def t1331 : Tree := .node t1312 5441755674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) t1350
theorem t1331_ok : t1331.ok = true := Tree.ok_node (by decide +kernel) t1312_ok t1350_ok
noncomputable def t1293 : Tree := .node t1255 5436449178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0] (.spine 1 30) t1331
theorem t1293_ok : t1293.ok = true := Tree.ok_node (by decide +kernel) t1255_ok t1331_ok
noncomputable def t1370 : Tree := .node Tree.nil 5443487978 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1370_ok : t1370.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1371 : Tree := .node t1370 5443488154 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1371_ok : t1371.ok = true := Tree.ok_node (by decide +kernel) t1370_ok rfl
noncomputable def t1373 : Tree := .node Tree.nil 5443488922 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1373_ok : t1373.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1372 : Tree := .node t1371 5443488362 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1373
theorem t1372_ok : t1372.ok = true := Tree.ok_node (by decide +kernel) t1371_ok t1373_ok
noncomputable def t1375 : Tree := .node Tree.nil 5443585178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1375_ok : t1375.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1376 : Tree := .node t1375 5445294618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1376_ok : t1376.ok = true := Tree.ok_node (by decide +kernel) t1375_ok rfl
noncomputable def t1378 : Tree := .node Tree.nil 5445626394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1378_ok : t1378.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1377 : Tree := .node t1376 5445376538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 0))))) [] (.loop 30) t1378
theorem t1377_ok : t1377.ok = true := Tree.ok_node (by decide +kernel) t1376_ok t1378_ok
noncomputable def t1374 : Tree := .node t1372 5443557914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t1377
theorem t1374_ok : t1374.ok = true := Tree.ok_node (by decide +kernel) t1372_ok t1377_ok
noncomputable def t1380 : Tree := .node Tree.nil 5445687834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1380_ok : t1380.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1381 : Tree := .node t1380 5445689462 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t1381_ok : t1381.ok = true := Tree.ok_node (by decide +kernel) t1380_ok rfl
noncomputable def t1383 : Tree := .node Tree.nil 5445689754 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1383_ok : t1383.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1382 : Tree := .node t1381 5445689706 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) t1383
theorem t1382_ok : t1382.ok = true := Tree.ok_node (by decide +kernel) t1381_ok t1383_ok
noncomputable def t1385 : Tree := .node Tree.nil 5445884442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t1385_ok : t1385.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1387 : Tree := .node Tree.nil 5445886314 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) Tree.nil
theorem t1387_ok : t1387.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1386 : Tree := .node t1385 5445886070 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t1387
theorem t1386_ok : t1386.ok = true := Tree.ok_node (by decide +kernel) t1385_ok t1387_ok
noncomputable def t1384 : Tree := .node t1382 5445872154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t1386
theorem t1384_ok : t1384.ok = true := Tree.ok_node (by decide +kernel) t1382_ok t1386_ok
noncomputable def t1379 : Tree := .node t1374 5445675546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 0))))) [] (.loop 30) t1384
theorem t1379_ok : t1379.ok = true := Tree.ok_node (by decide +kernel) t1374_ok t1384_ok
noncomputable def t1389 : Tree := .node Tree.nil 5445911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 0] (.loop 30) Tree.nil
theorem t1389_ok : t1389.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1390 : Tree := .node t1389 5445912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t1390_ok : t1390.ok = true := Tree.ok_node (by decide +kernel) t1389_ok rfl
noncomputable def t1392 : Tree := .node Tree.nil 5445914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1392_ok : t1392.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1391 : Tree := .node t1390 5445912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t1392
theorem t1391_ok : t1391.ok = true := Tree.ok_node (by decide +kernel) t1390_ok t1392_ok
noncomputable def t1394 : Tree := .node Tree.nil 5445916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t1394_ok : t1394.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1395 : Tree := .node t1394 5445916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) Tree.nil
theorem t1395_ok : t1395.ok = true := Tree.ok_node (by decide +kernel) t1394_ok rfl
noncomputable def t1397 : Tree := .node Tree.nil 5445917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 3 30) Tree.nil
theorem t1397_ok : t1397.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1396 : Tree := .node t1395 5445916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t1397
theorem t1396_ok : t1396.ok = true := Tree.ok_node (by decide +kernel) t1395_ok t1397_ok
noncomputable def t1393 : Tree := .node t1391 5445915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t1396
theorem t1393_ok : t1393.ok = true := Tree.ok_node (by decide +kernel) t1391_ok t1396_ok
noncomputable def t1399 : Tree := .node Tree.nil 5448981018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1399_ok : t1399.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1400 : Tree := .node t1399 5448985114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 1))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1400_ok : t1400.ok = true := Tree.ok_node (by decide +kernel) t1399_ok rfl
noncomputable def t1402 : Tree := .node Tree.nil 5449083418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1)))))] [(1, 4)] 0) Tree.nil
theorem t1402_ok : t1402.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1401 : Tree := .node t1400 5449030170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 1))))) [] (.loop 30) t1402
theorem t1401_ok : t1401.ok = true := Tree.ok_node (by decide +kernel) t1400_ok t1402_ok
noncomputable def t1404 : Tree := .node Tree.nil 5449240730 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1404_ok : t1404.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1406 : Tree := .node Tree.nil 5449255146 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1406_ok : t1406.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1405 : Tree := .node t1404 5449255130 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t1406
theorem t1405_ok : t1405.ok = true := Tree.ok_node (by decide +kernel) t1404_ok t1406_ok
noncomputable def t1403 : Tree := .node t1401 5449226778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) t1405
theorem t1403_ok : t1403.ok = true := Tree.ok_node (by decide +kernel) t1401_ok t1405_ok
noncomputable def t1398 : Tree := .node t1393 5445917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 2 30) t1403
theorem t1398_ok : t1398.ok = true := Tree.ok_node (by decide +kernel) t1393_ok t1403_ok
noncomputable def t1388 : Tree := .node t1379 5445886362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t1398
theorem t1388_ok : t1388.ok = true := Tree.ok_node (by decide +kernel) t1379_ok t1398_ok
noncomputable def t1408 : Tree := .node Tree.nil 5449255530 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1408_ok : t1408.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1409 : Tree := .node t1408 5449256090 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1409_ok : t1409.ok = true := Tree.ok_node (by decide +kernel) t1408_ok rfl
noncomputable def t1411 : Tree := .node Tree.nil 5449485530 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1411_ok : t1411.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1410 : Tree := .node t1409 5449485146 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.sloop 1 16) t1411
theorem t1410_ok : t1410.ok = true := Tree.ok_node (by decide +kernel) t1409_ok t1411_ok
noncomputable def t1413 : Tree := .node Tree.nil 5452753434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1413_ok : t1413.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1414 : Tree := .node t1413 5452765722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1414_ok : t1414.ok = true := Tree.ok_node (by decide +kernel) t1413_ok rfl
noncomputable def t1416 : Tree := .node Tree.nil 5453081114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1416_ok : t1416.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1415 : Tree := .node t1414 5453048346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0)))))))) [] (.sloop 1 16) t1416
theorem t1415_ok : t1415.ok = true := Tree.ok_node (by decide +kernel) t1414_ok t1416_ok
noncomputable def t1412 : Tree := .node t1410 5449485546 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) t1415
theorem t1412_ok : t1412.ok = true := Tree.ok_node (by decide +kernel) t1410_ok t1415_ok
noncomputable def t1418 : Tree := .node Tree.nil 5453539866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1418_ok : t1418.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1419 : Tree := .node t1418 5453552154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1419_ok : t1419.ok = true := Tree.ok_node (by decide +kernel) t1418_ok rfl
noncomputable def t1421 : Tree := .node Tree.nil 5454080538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t1421_ok : t1421.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1420 : Tree := .node t1419 5453883930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2)))))))) [] (.sloop 2 16) t1421
theorem t1420_ok : t1420.ok = true := Tree.ok_node (by decide +kernel) t1419_ok t1421_ok
noncomputable def t1423 : Tree := .node Tree.nil 5454326298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1423_ok : t1423.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1425 : Tree := .node Tree.nil 5454340214 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1425_ok : t1425.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1424 : Tree := .node t1423 5454338586 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1425
theorem t1424_ok : t1424.ok = true := Tree.ok_node (by decide +kernel) t1423_ok t1425_ok
noncomputable def t1422 : Tree := .node t1420 5454277146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 3 30) t1424
theorem t1422_ok : t1422.ok = true := Tree.ok_node (by decide +kernel) t1420_ok t1424_ok
noncomputable def t1417 : Tree := .node t1412 5453097498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2)))))))) [] (.loop 30) t1422
theorem t1417_ok : t1417.ok = true := Tree.ok_node (by decide +kernel) t1412_ok t1422_ok
noncomputable def t1427 : Tree := .node Tree.nil 5454340506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1427_ok : t1427.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1428 : Tree := .node t1427 5455063578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1428_ok : t1428.ok = true := Tree.ok_node (by decide +kernel) t1427_ok rfl
noncomputable def t1430 : Tree := .node Tree.nil 5455125018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1430_ok : t1430.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1429 : Tree := .node t1428 5455112730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) t1430
theorem t1429_ok : t1429.ok = true := Tree.ok_node (by decide +kernel) t1428_ok t1430_ok
noncomputable def t1432 : Tree := .node Tree.nil 5455126890 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1432_ok : t1432.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1433 : Tree := .node t1432 5455126938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1433_ok : t1433.ok = true := Tree.ok_node (by decide +kernel) t1432_ok rfl
noncomputable def t1435 : Tree := .node Tree.nil 5455321626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1435_ok : t1435.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1434 : Tree := .node t1433 5455309338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t1435
theorem t1434_ok : t1434.ok = true := Tree.ok_node (by decide +kernel) t1433_ok t1435_ok
noncomputable def t1431 : Tree := .node t1429 5455126646 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.loop 30) t1434
theorem t1431_ok : t1431.ok = true := Tree.ok_node (by decide +kernel) t1429_ok t1434_ok
noncomputable def t1437 : Tree := .node Tree.nil 5455323498 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1437_ok : t1437.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1438 : Tree := .node t1437 5455323546 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1438_ok : t1438.ok = true := Tree.ok_node (by decide +kernel) t1437_ok rfl
noncomputable def t1440 : Tree := .node Tree.nil 5456042522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1)))))] [] 0) Tree.nil
theorem t1440_ok : t1440.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1439 : Tree := .node t1438 5455899162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))))))] [(1, 4)] 0) t1440
theorem t1439_ok : t1439.ok = true := Tree.ok_node (by decide +kernel) t1438_ok t1440_ok
noncomputable def t1442 : Tree := .node Tree.nil 5456070874 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t1442_ok : t1442.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1444 : Tree := .node Tree.nil 5456071066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t1444_ok : t1444.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1443 : Tree := .node t1442 5456070890 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t1444
theorem t1443_ok : t1443.ok = true := Tree.ok_node (by decide +kernel) t1442_ok t1444_ok
noncomputable def t1441 : Tree := .node t1439 5456056474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) t1443
theorem t1441_ok : t1441.ok = true := Tree.ok_node (by decide +kernel) t1439_ok t1443_ok
noncomputable def t1436 : Tree := .node t1431 5455323254 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0, 0] (.loop 30) t1441
theorem t1436_ok : t1436.ok = true := Tree.ok_node (by decide +kernel) t1431_ok t1441_ok
noncomputable def t1426 : Tree := .node t1417 5454340458 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1436
theorem t1426_ok : t1426.ok = true := Tree.ok_node (by decide +kernel) t1417_ok t1436_ok
noncomputable def t1407 : Tree := .node t1388 5449255322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t1426
theorem t1407_ok : t1407.ok = true := Tree.ok_node (by decide +kernel) t1388_ok t1426_ok
noncomputable def t1446 : Tree := .node Tree.nil 5456071834 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t1446_ok : t1446.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1447 : Tree := .node t1446 5457029658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2)))))))) [] (.sloop 1 16) Tree.nil
theorem t1447_ok : t1447.ok = true := Tree.ok_node (by decide +kernel) t1446_ok rfl
noncomputable def t1449 : Tree := .node Tree.nil 5457422874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1449_ok : t1449.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1448 : Tree := .node t1447 5457226266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t1449
theorem t1448_ok : t1448.ok = true := Tree.ok_node (by decide +kernel) t1447_ok t1449_ok
noncomputable def t1451 : Tree := .node Tree.nil 5457484314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1451_ok : t1451.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1452 : Tree := .node t1451 5459192346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1452_ok : t1452.ok = true := Tree.ok_node (by decide +kernel) t1451_ok rfl
noncomputable def t1454 : Tree := .node Tree.nil 5459548698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1454_ok : t1454.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1453 : Tree := .node t1452 5459487258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1454
theorem t1453_ok : t1453.ok = true := Tree.ok_node (by decide +kernel) t1452_ok t1454_ok
noncomputable def t1450 : Tree := .node t1448 5457472026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) t1453
theorem t1450_ok : t1450.ok = true := Tree.ok_node (by decide +kernel) t1448_ok t1453_ok
noncomputable def t1456 : Tree := .node Tree.nil 5459575962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1456_ok : t1456.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1457 : Tree := .node t1456 5462092314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1457_ok : t1457.ok = true := Tree.ok_node (by decide +kernel) t1456_ok rfl
noncomputable def t1459 : Tree := .node Tree.nil 5462190618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1459_ok : t1459.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1458 : Tree := .node t1457 5462141466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))))) [] (.loop 30) t1459
theorem t1458_ok : t1458.ok = true := Tree.ok_node (by decide +kernel) t1457_ok t1459_ok
noncomputable def t1461 : Tree := .node Tree.nil 5462204534 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1461_ok : t1461.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1463 : Tree := .node Tree.nil 5462204826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1463_ok : t1463.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1462 : Tree := .node t1461 5462204778 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.sloop 1 16) t1463
theorem t1462_ok : t1462.ok = true := Tree.ok_node (by decide +kernel) t1461_ok t1463_ok
noncomputable def t1460 : Tree := .node t1458 5462202906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t1462
theorem t1460_ok : t1460.ok = true := Tree.ok_node (by decide +kernel) t1458_ok t1462_ok
noncomputable def t1455 : Tree := .node t1450 5459560986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1460
theorem t1455_ok : t1455.ok = true := Tree.ok_node (by decide +kernel) t1450_ok t1460_ok
noncomputable def t1465 : Tree := .node Tree.nil 5462632986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1465_ok : t1465.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1466 : Tree := .node t1465 5462694426 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1466_ok : t1466.ok = true := Tree.ok_node (by decide +kernel) t1465_ok rfl
noncomputable def t1468 : Tree := .node Tree.nil 5462721690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1468_ok : t1468.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1467 : Tree := .node t1466 5462706714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1468
theorem t1467_ok : t1467.ok = true := Tree.ok_node (by decide +kernel) t1466_ok t1468_ok
noncomputable def t1470 : Tree := .node Tree.nil 5463173658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1470_ok : t1470.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1471 : Tree := .node t1470 5463185946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1471_ok : t1471.ok = true := Tree.ok_node (by decide +kernel) t1470_ok rfl
noncomputable def t1473 : Tree := .node Tree.nil 5463357978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1473_ok : t1473.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1472 : Tree := .node t1471 5463345690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 0))))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1473
theorem t1472_ok : t1472.ok = true := Tree.ok_node (by decide +kernel) t1471_ok t1473_ok
noncomputable def t1469 : Tree := .node t1467 5463111194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1472
theorem t1469_ok : t1469.ok = true := Tree.ok_node (by decide +kernel) t1467_ok t1472_ok
noncomputable def t1475 : Tree := .node Tree.nil 5463382554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1475_ok : t1475.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1476 : Tree := .node t1475 5463384182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1476_ok : t1476.ok = true := Tree.ok_node (by decide +kernel) t1475_ok rfl
noncomputable def t1478 : Tree := .node Tree.nil 5463384474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1478_ok : t1478.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1477 : Tree := .node t1476 5463384426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1478
theorem t1477_ok : t1477.ok = true := Tree.ok_node (by decide +kernel) t1476_ok t1478_ok
noncomputable def t1480 : Tree := .node Tree.nil 5463419418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1480_ok : t1480.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1482 : Tree := .node Tree.nil 5463508122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1482_ok : t1482.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1481 : Tree := .node t1480 5463493146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t1482
theorem t1481_ok : t1481.ok = true := Tree.ok_node (by decide +kernel) t1480_ok t1482_ok
noncomputable def t1479 : Tree := .node t1477 5463396506 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [] (.sloop 1 16) t1481
theorem t1479_ok : t1479.ok = true := Tree.ok_node (by decide +kernel) t1477_ok t1481_ok
noncomputable def t1474 : Tree := .node t1469 5463370266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t1479
theorem t1474_ok : t1474.ok = true := Tree.ok_node (by decide +kernel) t1469_ok t1479_ok
noncomputable def t1464 : Tree := .node t1455 5462338074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0))))) [] (.sloop 1 16) t1474
theorem t1464_ok : t1464.ok = true := Tree.ok_node (by decide +kernel) t1455_ok t1474_ok
noncomputable def t1484 : Tree := .node Tree.nil 5463621786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1484_ok : t1484.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1485 : Tree := .node t1484 5463622554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1485_ok : t1485.ok = true := Tree.ok_node (by decide +kernel) t1484_ok rfl
noncomputable def t1487 : Tree := .node Tree.nil 5463624042 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1487_ok : t1487.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1486 : Tree := .node t1485 5463623322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t1487
theorem t1486_ok : t1486.ok = true := Tree.ok_node (by decide +kernel) t1485_ok t1487_ok
noncomputable def t1489 : Tree := .node Tree.nil 5463626154 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1489_ok : t1489.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1490 : Tree := .node t1489 5463626346 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1490_ok : t1490.ok = true := Tree.ok_node (by decide +kernel) t1489_ok rfl
noncomputable def t1492 : Tree := .node Tree.nil 5463628074 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1492_ok : t1492.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1491 : Tree := .node t1490 5463626394 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t1492
theorem t1491_ok : t1491.ok = true := Tree.ok_node (by decide +kernel) t1490_ok t1492_ok
noncomputable def t1488 : Tree := .node t1486 5463624090 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t1491
theorem t1488_ok : t1488.ok = true := Tree.ok_node (by decide +kernel) t1486_ok t1491_ok
noncomputable def t1494 : Tree := .node Tree.nil 5463630954 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1494_ok : t1494.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1495 : Tree := .node t1494 5463631002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t1495_ok : t1495.ok = true := Tree.ok_node (by decide +kernel) t1494_ok rfl
noncomputable def t1497 : Tree := .node Tree.nil 5463677466 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1497_ok : t1497.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1496 : Tree := .node t1495 5463631434 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t1497
theorem t1496_ok : t1496.ok = true := Tree.ok_node (by decide +kernel) t1495_ok t1497_ok
noncomputable def t1499 : Tree := .node Tree.nil 5473606170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1499_ok : t1499.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1501 : Tree := .node Tree.nil 5473679898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1501_ok : t1501.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1500 : Tree := .node t1499 5473620122 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 1))))) (.var 0)))) [] (.loop 30) t1501
theorem t1500_ok : t1500.ok = true := Tree.ok_node (by decide +kernel) t1499_ok t1501_ok
noncomputable def t1498 : Tree := .node t1496 5473593882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.app (.var 0) (.var 0)))))) (.var 0)))) [] (.loop 30) t1500
theorem t1498_ok : t1498.ok = true := Tree.ok_node (by decide +kernel) t1496_ok t1500_ok
noncomputable def t1493 : Tree := .node t1488 5463628362 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t1498
theorem t1493_ok : t1493.ok = true := Tree.ok_node (by decide +kernel) t1488_ok t1498_ok
noncomputable def t1503 : Tree := .node Tree.nil 5473692186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1503_ok : t1503.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1504 : Tree := .node t1503 5473802778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1504_ok : t1504.ok = true := Tree.ok_node (by decide +kernel) t1503_ok rfl
noncomputable def t1506 : Tree := .node Tree.nil 5473804650 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1506_ok : t1506.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1505 : Tree := .node t1504 5473804406 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t1506
theorem t1505_ok : t1505.ok = true := Tree.ok_node (by decide +kernel) t1504_ok t1506_ok
noncomputable def t1508 : Tree := .node Tree.nil 5473888794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1508_ok : t1508.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1509 : Tree := .node t1508 5473937946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t1509_ok : t1509.ok = true := Tree.ok_node (by decide +kernel) t1508_ok rfl
noncomputable def t1511 : Tree := .node Tree.nil 5473999386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1511_ok : t1511.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1510 : Tree := .node t1509 5473987098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)))) [0, 0] (.spine 1 30) t1511
theorem t1510_ok : t1510.ok = true := Tree.ok_node (by decide +kernel) t1509_ok t1511_ok
noncomputable def t1507 : Tree := .node t1505 5473804698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t1510
theorem t1507_ok : t1507.ok = true := Tree.ok_node (by decide +kernel) t1505_ok t1510_ok
noncomputable def t1513 : Tree := .node Tree.nil 5474001258 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1513_ok : t1513.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1514 : Tree := .node t1513 5474001306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1514_ok : t1514.ok = true := Tree.ok_node (by decide +kernel) t1513_ok rfl
noncomputable def t1516 : Tree := .node Tree.nil 5474046106 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1516_ok : t1516.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1515 : Tree := .node t1514 5474013338 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.loop 30) t1516
theorem t1515_ok : t1515.ok = true := Tree.ok_node (by decide +kernel) t1514_ok t1516_ok
noncomputable def t1518 : Tree := .node Tree.nil 5474195994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1518_ok : t1518.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1520 : Tree := .node Tree.nil 5474197866 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1520_ok : t1520.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1519 : Tree := .node t1518 5474197622 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0, 0] (.loop 30) t1520
theorem t1519_ok : t1519.ok = true := Tree.ok_node (by decide +kernel) t1518_ok t1520_ok
noncomputable def t1517 : Tree := .node t1515 5474183706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t1519
theorem t1517_ok : t1517.ok = true := Tree.ok_node (by decide +kernel) t1515_ok t1519_ok
noncomputable def t1512 : Tree := .node t1507 5474001014 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t1517
theorem t1512_ok : t1512.ok = true := Tree.ok_node (by decide +kernel) t1507_ok t1517_ok
noncomputable def t1502 : Tree := .node t1493 5473688090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)))) [] (.loop 30) t1512
theorem t1502_ok : t1502.ok = true := Tree.ok_node (by decide +kernel) t1493_ok t1512_ok
noncomputable def t1483 : Tree := .node t1464 5463609974 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t1502
theorem t1483_ok : t1483.ok = true := Tree.ok_node (by decide +kernel) t1464_ok t1502_ok
noncomputable def t1445 : Tree := .node t1407 5456071274 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t1483
theorem t1445_ok : t1445.ok = true := Tree.ok_node (by decide +kernel) t1407_ok t1483_ok
noncomputable def t1369 : Tree := .node t1293 5443487962 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1445
theorem t1369_ok : t1369.ok = true := Tree.ok_node (by decide +kernel) t1293_ok t1445_ok
noncomputable def t1522 : Tree := .node Tree.nil 5474226650 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1522_ok : t1522.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1523 : Tree := .node t1522 5474392602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1523_ok : t1523.ok = true := Tree.ok_node (by decide +kernel) t1522_ok rfl
noncomputable def t1525 : Tree := .node Tree.nil 5474419318 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1525_ok : t1525.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1524 : Tree := .node t1523 5474406554 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1525
theorem t1524_ok : t1524.ok = true := Tree.ok_node (by decide +kernel) t1523_ok t1525_ok
noncomputable def t1527 : Tree := .node Tree.nil 5474420970 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1527_ok : t1527.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1528 : Tree := .node t1527 5474421146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1528_ok : t1528.ok = true := Tree.ok_node (by decide +kernel) t1527_ok rfl
noncomputable def t1530 : Tree := .node Tree.nil 5474421914 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1530_ok : t1530.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1529 : Tree := .node t1528 5474421354 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1530
theorem t1529_ok : t1529.ok = true := Tree.ok_node (by decide +kernel) t1528_ok t1530_ok
noncomputable def t1526 : Tree := .node t1524 5474420954 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t1529
theorem t1526_ok : t1526.ok = true := Tree.ok_node (by decide +kernel) t1524_ok t1529_ok
noncomputable def t1532 : Tree := .node Tree.nil 5474724378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1532_ok : t1532.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1533 : Tree := .node t1532 5474773530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1533_ok : t1533.ok = true := Tree.ok_node (by decide +kernel) t1532_ok rfl
noncomputable def t1535 : Tree := .node Tree.nil 5474832538 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1535_ok : t1535.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1534 : Tree := .node t1533 5474785818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t1535
theorem t1534_ok : t1534.ok = true := Tree.ok_node (by decide +kernel) t1533_ok t1535_ok
noncomputable def t1537 : Tree := .node Tree.nil 5475289626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1537_ok : t1537.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1539 : Tree := .node Tree.nil 5475940890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1539_ok : t1539.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1538 : Tree := .node t1537 5475304602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) t1539
theorem t1538_ok : t1538.ok = true := Tree.ok_node (by decide +kernel) t1537_ok t1539_ok
noncomputable def t1536 : Tree := .node t1534 5475215898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.var 0)))) [] (.sloop 2 16) t1538
theorem t1536_ok : t1536.ok = true := Tree.ok_node (by decide +kernel) t1534_ok t1538_ok
noncomputable def t1531 : Tree := .node t1526 5474675226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))) (.var 0)))) [] (.sloop 1 16) t1536
theorem t1531_ok : t1531.ok = true := Tree.ok_node (by decide +kernel) t1526_ok t1536_ok
noncomputable def t1541 : Tree := .node Tree.nil 5475965466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1541_ok : t1541.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1542 : Tree := .node t1541 5475967094 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1542_ok : t1542.ok = true := Tree.ok_node (by decide +kernel) t1541_ok rfl
noncomputable def t1544 : Tree := .node Tree.nil 5475967386 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1544_ok : t1544.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1543 : Tree := .node t1542 5475967338 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) t1544
theorem t1543_ok : t1543.ok = true := Tree.ok_node (by decide +kernel) t1542_ok t1544_ok
noncomputable def t1546 : Tree := .node Tree.nil 5476002330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1546_ok : t1546.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1547 : Tree := .node t1546 5476076058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1547_ok : t1547.ok = true := Tree.ok_node (by decide +kernel) t1546_ok rfl
noncomputable def t1549 : Tree := .node Tree.nil 5476091034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1549_ok : t1549.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1548 : Tree := .node t1547 5476090938 (.app (.lam (.app (.var 0) (.lam (.lam (.var 2))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t1549
theorem t1548_ok : t1548.ok = true := Tree.ok_node (by decide +kernel) t1547_ok t1549_ok
noncomputable def t1545 : Tree := .node t1543 5475979418 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [] (.loop 30) t1548
theorem t1545_ok : t1545.ok = true := Tree.ok_node (by decide +kernel) t1543_ok t1548_ok
noncomputable def t1551 : Tree := .node Tree.nil 5476204698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1551_ok : t1551.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1552 : Tree := .node t1551 5476204986 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1552_ok : t1552.ok = true := Tree.ok_node (by decide +kernel) t1551_ok rfl
noncomputable def t1554 : Tree := .node Tree.nil 5476205802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1554_ok : t1554.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1553 : Tree := .node t1552 5476205466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1554
theorem t1553_ok : t1553.ok = true := Tree.ok_node (by decide +kernel) t1552_ok t1554_ok
noncomputable def t1556 : Tree := .node Tree.nil 5476206954 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1556_ok : t1556.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1558 : Tree := .node Tree.nil 5476207770 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1558_ok : t1558.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1557 : Tree := .node t1556 5476207002 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1558
theorem t1557_ok : t1557.ok = true := Tree.ok_node (by decide +kernel) t1556_ok t1558_ok
noncomputable def t1555 : Tree := .node t1553 5476206234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1557
theorem t1555_ok : t1555.ok = true := Tree.ok_node (by decide +kernel) t1553_ok t1557_ok
noncomputable def t1550 : Tree := .node t1545 5476192886 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) t1555
theorem t1550_ok : t1550.ok = true := Tree.ok_node (by decide +kernel) t1545_ok t1555_ok
noncomputable def t1540 : Tree := .node t1531 5475953178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) t1550
theorem t1540_ok : t1540.ok = true := Tree.ok_node (by decide +kernel) t1531_ok t1550_ok
noncomputable def t1560 : Tree := .node Tree.nil 5476209066 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1560_ok : t1560.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1561 : Tree := .node t1560 5476209258 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t1561_ok : t1561.ok = true := Tree.ok_node (by decide +kernel) t1560_ok rfl
noncomputable def t1563 : Tree := .node Tree.nil 5476210986 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1563_ok : t1563.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1562 : Tree := .node t1561 5476209306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t1563
theorem t1562_ok : t1562.ok = true := Tree.ok_node (by decide +kernel) t1561_ok t1563_ok
noncomputable def t1565 : Tree := .node Tree.nil 5476213818 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1565_ok : t1565.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1566 : Tree := .node t1565 5476213866 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1566_ok : t1566.ok = true := Tree.ok_node (by decide +kernel) t1565_ok rfl
noncomputable def t1568 : Tree := .node Tree.nil 5476214346 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1568_ok : t1568.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1567 : Tree := .node t1566 5476213914 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) t1568
theorem t1567_ok : t1567.ok = true := Tree.ok_node (by decide +kernel) t1566_ok t1568_ok
noncomputable def t1564 : Tree := .node t1562 5476211274 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1567
theorem t1564_ok : t1564.ok = true := Tree.ok_node (by decide +kernel) t1562_ok t1567_ok
noncomputable def t1570 : Tree := .node Tree.nil 5477785326 (.app (.lam (.lam (.lam (.app (.var 2) (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1570_ok : t1570.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1571 : Tree := .node t1570 5477792238 (.app (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1571_ok : t1571.ok = true := Tree.ok_node (by decide +kernel) t1570_ok rfl
noncomputable def t1573 : Tree := .node Tree.nil 5477856182 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1573_ok : t1573.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1572 : Tree := .node t1571 5477850550 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1573
theorem t1572_ok : t1572.ok = true := Tree.ok_node (by decide +kernel) t1571_ok t1573_ok
noncomputable def t1575 : Tree := .node Tree.nil 5477878710 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1575_ok : t1575.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1577 : Tree := .node Tree.nil 5478023322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 0)))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1577_ok : t1577.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1576 : Tree := .node t1575 5477879414 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1577
theorem t1576_ok : t1576.ok = true := Tree.ok_node (by decide +kernel) t1575_ok t1577_ok
noncomputable def t1574 : Tree := .node t1572 5477856886 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1576
theorem t1574_ok : t1574.ok = true := Tree.ok_node (by decide +kernel) t1572_ok t1576_ok
noncomputable def t1569 : Tree := .node t1564 5476260378 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1574
theorem t1569_ok : t1569.ok = true := Tree.ok_node (by decide +kernel) t1564_ok t1574_ok
noncomputable def t1579 : Tree := .node Tree.nil 5478024858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1579_ok : t1579.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1580 : Tree := .node t1579 5478025578 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1580_ok : t1580.ok = true := Tree.ok_node (by decide +kernel) t1579_ok rfl
noncomputable def t1582 : Tree := .node Tree.nil 5478027930 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1582_ok : t1582.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1581 : Tree := .node t1580 5478025626 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1582
theorem t1581_ok : t1581.ok = true := Tree.ok_node (by decide +kernel) t1580_ok t1582_ok
noncomputable def t1584 : Tree := .node Tree.nil 5478030746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1584_ok : t1584.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1585 : Tree := .node t1584 5478031002 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1585_ok : t1585.ok = true := Tree.ok_node (by decide +kernel) t1584_ok rfl
noncomputable def t1587 : Tree := .node Tree.nil 5478037866 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1587_ok : t1587.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1586 : Tree := .node t1585 5478032538 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1587
theorem t1586_ok : t1586.ok = true := Tree.ok_node (by decide +kernel) t1585_ok t1587_ok
noncomputable def t1583 : Tree := .node t1581 5478030234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1586
theorem t1583_ok : t1583.ok = true := Tree.ok_node (by decide +kernel) t1581_ok t1586_ok
noncomputable def t1589 : Tree := .node Tree.nil 5478040218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1589_ok : t1589.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1590 : Tree := .node t1589 5478042074 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1590_ok : t1590.ok = true := Tree.ok_node (by decide +kernel) t1589_ok rfl
noncomputable def t1592 : Tree := .node Tree.nil 5478043290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1592_ok : t1592.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1591 : Tree := .node t1590 5478043034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1592
theorem t1591_ok : t1591.ok = true := Tree.ok_node (by decide +kernel) t1590_ok t1592_ok
noncomputable def t1594 : Tree := .node Tree.nil 5478049434 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1594_ok : t1594.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1596 : Tree := .node Tree.nil 5478050202 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1596_ok : t1596.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1595 : Tree := .node t1594 5478050154 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1596
theorem t1595_ok : t1595.ok = true := Tree.ok_node (by decide +kernel) t1594_ok t1596_ok
noncomputable def t1593 : Tree := .node t1591 5478046362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1595
theorem t1593_ok : t1593.ok = true := Tree.ok_node (by decide +kernel) t1591_ok t1595_ok
noncomputable def t1588 : Tree := .node t1583 5478037914 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1593
theorem t1588_ok : t1588.ok = true := Tree.ok_node (by decide +kernel) t1583_ok t1593_ok
noncomputable def t1578 : Tree := .node t1569 5478024090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1588
theorem t1578_ok : t1578.ok = true := Tree.ok_node (by decide +kernel) t1569_ok t1588_ok
noncomputable def t1559 : Tree := .node t1540 5476208874 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t1578
theorem t1559_ok : t1559.ok = true := Tree.ok_node (by decide +kernel) t1540_ok t1578_ok
noncomputable def t1598 : Tree := .node Tree.nil 5478053018 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1598_ok : t1598.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1599 : Tree := .node t1598 5478053450 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1599_ok : t1599.ok = true := Tree.ok_node (by decide +kernel) t1598_ok rfl
noncomputable def t1601 : Tree := .node Tree.nil 5478060506 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1601_ok : t1601.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1600 : Tree := .node t1599 5478060186 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1601
theorem t1600_ok : t1600.ok = true := Tree.ok_node (by decide +kernel) t1599_ok t1601_ok
noncomputable def t1603 : Tree := .node Tree.nil 5478061674 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1603_ok : t1603.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1604 : Tree := .node t1603 5478061722 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1604_ok : t1604.ok = true := Tree.ok_node (by decide +kernel) t1603_ok rfl
noncomputable def t1606 : Tree := .node Tree.nil 5478062490 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1606_ok : t1606.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1605 : Tree := .node t1604 5478062442 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1606
theorem t1605_ok : t1605.ok = true := Tree.ok_node (by decide +kernel) t1604_ok t1606_ok
noncomputable def t1602 : Tree := .node t1600 5478061482 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1605
theorem t1602_ok : t1602.ok = true := Tree.ok_node (by decide +kernel) t1600_ok t1605_ok
noncomputable def t1608 : Tree := .node Tree.nil 5478074602 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1608_ok : t1608.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1609 : Tree := .node t1608 5478074778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1609_ok : t1609.ok = true := Tree.ok_node (by decide +kernel) t1608_ok rfl
noncomputable def t1611 : Tree := .node Tree.nil 5478075546 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1611_ok : t1611.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1610 : Tree := .node t1609 5478074986 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1611
theorem t1610_ok : t1610.ok = true := Tree.ok_node (by decide +kernel) t1609_ok t1611_ok
noncomputable def t1613 : Tree := .node Tree.nil 5478089370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1613_ok : t1613.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1615 : Tree := .node Tree.nil 5478090602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1615_ok : t1615.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1614 : Tree := .node t1613 5478090474 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1615
theorem t1614_ok : t1614.ok = true := Tree.ok_node (by decide +kernel) t1613_ok t1615_ok
noncomputable def t1612 : Tree := .node t1610 5478089322 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1614
theorem t1612_ok : t1612.ok = true := Tree.ok_node (by decide +kernel) t1610_ok t1614_ok
noncomputable def t1607 : Tree := .node t1602 5478074586 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1612
theorem t1607_ok : t1607.ok = true := Tree.ok_node (by decide +kernel) t1602_ok t1612_ok
noncomputable def t1617 : Tree := .node Tree.nil 5478092394 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1617_ok : t1617.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1618 : Tree := .node t1617 5478092442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1618_ok : t1618.ok = true := Tree.ok_node (by decide +kernel) t1617_ok rfl
noncomputable def t1620 : Tree := .node Tree.nil 5478094506 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t1620_ok : t1620.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1619 : Tree := .node t1618 5478093738 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1620
theorem t1619_ok : t1619.ok = true := Tree.ok_node (by decide +kernel) t1618_ok t1620_ok
noncomputable def t1622 : Tree := .node Tree.nil 5478095466 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1622_ok : t1622.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1623 : Tree := .node t1622 5478095514 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1623_ok : t1623.ok = true := Tree.ok_node (by decide +kernel) t1622_ok rfl
noncomputable def t1625 : Tree := .node Tree.nil 5478098538 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1625_ok : t1625.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1624 : Tree := .node t1623 5478098346 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1625
theorem t1624_ok : t1624.ok = true := Tree.ok_node (by decide +kernel) t1623_ok t1625_ok
noncomputable def t1621 : Tree := .node t1619 5478095274 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) t1624
theorem t1621_ok : t1621.ok = true := Tree.ok_node (by decide +kernel) t1619_ok t1624_ok
noncomputable def t1627 : Tree := .node Tree.nil 5478099306 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1627_ok : t1627.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1628 : Tree := .node t1627 5478099354 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1628_ok : t1628.ok = true := Tree.ok_node (by decide +kernel) t1627_ok rfl
noncomputable def t1630 : Tree := .node Tree.nil 5478102170 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1630_ok : t1630.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1629 : Tree := .node t1628 5478101610 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1630
theorem t1629_ok : t1629.ok = true := Tree.ok_node (by decide +kernel) t1628_ok t1630_ok
noncomputable def t1632 : Tree := .node Tree.nil 5478106794 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1632_ok : t1632.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1634 : Tree := .node Tree.nil 5478107754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1634_ok : t1634.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1633 : Tree := .node t1632 5478107562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1634
theorem t1633_ok : t1633.ok = true := Tree.ok_node (by decide +kernel) t1632_ok t1634_ok
noncomputable def t1631 : Tree := .node t1629 5478106026 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1633
theorem t1631_ok : t1631.ok = true := Tree.ok_node (by decide +kernel) t1629_ok t1633_ok
noncomputable def t1626 : Tree := .node t1621 5478098586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1631
theorem t1626_ok : t1626.ok = true := Tree.ok_node (by decide +kernel) t1621_ok t1631_ok
noncomputable def t1616 : Tree := .node t1607 5478090666 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1626
theorem t1616_ok : t1616.ok = true := Tree.ok_node (by decide +kernel) t1607_ok t1626_ok
noncomputable def t1636 : Tree := .node Tree.nil 5478114474 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1636_ok : t1636.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1637 : Tree := .node t1636 5478115626 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1637_ok : t1637.ok = true := Tree.ok_node (by decide +kernel) t1636_ok rfl
noncomputable def t1639 : Tree := .node Tree.nil 5478115914 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1639_ok : t1639.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1638 : Tree := .node t1637 5478115866 (.app (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1639
theorem t1638_ok : t1638.ok = true := Tree.ok_node (by decide +kernel) t1637_ok t1639_ok
noncomputable def t1641 : Tree := .node Tree.nil 5478125994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1641_ok : t1641.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1642 : Tree := .node t1641 5478126186 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1642_ok : t1642.ok = true := Tree.ok_node (by decide +kernel) t1641_ok rfl
noncomputable def t1644 : Tree := .node Tree.nil 5478126762 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1644_ok : t1644.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1643 : Tree := .node t1642 5478126234 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1644
theorem t1643_ok : t1643.ok = true := Tree.ok_node (by decide +kernel) t1642_ok t1644_ok
noncomputable def t1640 : Tree := .node t1638 5478125802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1643
theorem t1640_ok : t1640.ok = true := Tree.ok_node (by decide +kernel) t1638_ok t1643_ok
noncomputable def t1646 : Tree := .node Tree.nil 5478128154 (.app (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1646_ok : t1646.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1647 : Tree := .node t1646 5478128202 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1647_ok : t1647.ok = true := Tree.ok_node (by decide +kernel) t1646_ok rfl
noncomputable def t1649 : Tree := .node Tree.nil 5478130026 (.app (.lam (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1649_ok : t1649.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1648 : Tree := .node t1647 5478129782 (.app (.lam (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1649
theorem t1648_ok : t1648.ok = true := Tree.ok_node (by decide +kernel) t1647_ok t1649_ok
noncomputable def t1651 : Tree := .node Tree.nil 5478130794 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1651_ok : t1651.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1653 : Tree := .node Tree.nil 5478130986 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1653_ok : t1653.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1652 : Tree := .node t1651 5478130842 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1653
theorem t1652_ok : t1652.ok = true := Tree.ok_node (by decide +kernel) t1651_ok t1653_ok
noncomputable def t1650 : Tree := .node t1648 5478130074 (.app (.lam (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1652
theorem t1650_ok : t1650.ok = true := Tree.ok_node (by decide +kernel) t1648_ok t1652_ok
noncomputable def t1645 : Tree := .node t1640 5478127914 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1650
theorem t1645_ok : t1645.ok = true := Tree.ok_node (by decide +kernel) t1640_ok t1650_ok
noncomputable def t1655 : Tree := .node Tree.nil 5478170778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1655_ok : t1655.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1656 : Tree := .node t1655 5478171066 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1656_ok : t1656.ok = true := Tree.ok_node (by decide +kernel) t1655_ok rfl
noncomputable def t1658 : Tree := .node Tree.nil 5478171114 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1658_ok : t1658.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1657 : Tree := .node t1656 5478171098 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1658
theorem t1657_ok : t1657.ok = true := Tree.ok_node (by decide +kernel) t1656_ok t1658_ok
noncomputable def t1660 : Tree := .node Tree.nil 5478171882 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1660_ok : t1660.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1661 : Tree := .node t1660 5478172074 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t1661_ok : t1661.ok = true := Tree.ok_node (by decide +kernel) t1660_ok rfl
noncomputable def t1663 : Tree := .node Tree.nil 5478172314 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1663_ok : t1663.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1662 : Tree := .node t1661 5478172266 (.app (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) t1663
theorem t1662_ok : t1662.ok = true := Tree.ok_node (by decide +kernel) t1661_ok t1663_ok
noncomputable def t1659 : Tree := .node t1657 5478171546 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1662
theorem t1659_ok : t1659.ok = true := Tree.ok_node (by decide +kernel) t1657_ok t1662_ok
noncomputable def t1665 : Tree := .node Tree.nil 5478173082 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1665_ok : t1665.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1666 : Tree := .node t1665 5478173850 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1666_ok : t1666.ok = true := Tree.ok_node (by decide +kernel) t1665_ok rfl
noncomputable def t1668 : Tree := .node Tree.nil 5478175146 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1668_ok : t1668.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1667 : Tree := .node t1666 5478174954 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1668
theorem t1667_ok : t1667.ok = true := Tree.ok_node (by decide +kernel) t1666_ok t1668_ok
noncomputable def t1670 : Tree := .node Tree.nil 5478175386 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1670_ok : t1670.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1672 : Tree := .node Tree.nil 5478177354 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1672_ok : t1672.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1671 : Tree := .node t1670 5478177066 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1672
theorem t1671_ok : t1671.ok = true := Tree.ok_node (by decide +kernel) t1670_ok t1672_ok
noncomputable def t1669 : Tree := .node t1667 5478175338 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1671
theorem t1669_ok : t1669.ok = true := Tree.ok_node (by decide +kernel) t1667_ok t1671_ok
noncomputable def t1664 : Tree := .node t1659 5478173034 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1669
theorem t1664_ok : t1664.ok = true := Tree.ok_node (by decide +kernel) t1659_ok t1669_ok
noncomputable def t1654 : Tree := .node t1645 5478131274 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1664
theorem t1654_ok : t1654.ok = true := Tree.ok_node (by decide +kernel) t1645_ok t1664_ok
noncomputable def t1635 : Tree := .node t1616 5478107802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1654
theorem t1635_ok : t1635.ok = true := Tree.ok_node (by decide +kernel) t1616_ok t1654_ok
noncomputable def t1597 : Tree := .node t1559 5478050970 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1635
theorem t1597_ok : t1597.ok = true := Tree.ok_node (by decide +kernel) t1559_ok t1635_ok
noncomputable def t1674 : Tree := .node Tree.nil 5478179946 (.app (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1674_ok : t1674.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1675 : Tree := .node t1674 5478179994 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1675_ok : t1675.ok = true := Tree.ok_node (by decide +kernel) t1674_ok rfl
noncomputable def t1677 : Tree := .node Tree.nil 5478180426 (.app (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1677_ok : t1677.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1676 : Tree := .node t1675 5478180138 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1677
theorem t1676_ok : t1676.ok = true := Tree.ok_node (by decide +kernel) t1675_ok t1677_ok
noncomputable def t1679 : Tree := .node Tree.nil 5478902298 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t1679_ok : t1679.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1680 : Tree := .node t1679 5478914586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t1680_ok : t1680.ok = true := Tree.ok_node (by decide +kernel) t1679_ok rfl
noncomputable def t1682 : Tree := .node Tree.nil 5478916506 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t1682_ok : t1682.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1681 : Tree := .node t1680 5478916458 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1682
theorem t1681_ok : t1681.ok = true := Tree.ok_node (by decide +kernel) t1680_ok t1682_ok
noncomputable def t1678 : Tree := .node t1676 5478839834 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1681
theorem t1678_ok : t1678.ok = true := Tree.ok_node (by decide +kernel) t1676_ok t1681_ok
noncomputable def t1684 : Tree := .node Tree.nil 5520087578 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.var 0))) [0, 0, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1684_ok : t1684.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1685 : Tree := .node t1684 5520127514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1685_ok : t1685.ok = true := Tree.ok_node (by decide +kernel) t1684_ok rfl
noncomputable def t1687 : Tree := .node Tree.nil 5520187754 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1687_ok : t1687.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1686 : Tree := .node t1685 5520187510 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t1687
theorem t1686_ok : t1686.ok = true := Tree.ok_node (by decide +kernel) t1685_ok t1687_ok
noncomputable def t1689 : Tree := .node Tree.nil 5520300570 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1689_ok : t1689.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1691 : Tree := .node Tree.nil 5520874010 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1691_ok : t1691.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1690 : Tree := .node t1689 5520792090 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.var 0))) [] (.spine 1 30) t1691
theorem t1690_ok : t1690.ok = true := Tree.ok_node (by decide +kernel) t1689_ok t1691_ok
noncomputable def t1688 : Tree := .node t1686 5520187802 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t1690
theorem t1688_ok : t1688.ok = true := Tree.ok_node (by decide +kernel) t1686_ok t1690_ok
noncomputable def t1683 : Tree := .node t1678 5519830554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.var 0))) [] (.loop 30) t1688
theorem t1683_ok : t1683.ok = true := Tree.ok_node (by decide +kernel) t1678_ok t1688_ok
noncomputable def t1693 : Tree := .node Tree.nil 5521173018 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1693_ok : t1693.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1694 : Tree := .node t1693 5521185306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1694_ok : t1694.ok = true := Tree.ok_node (by decide +kernel) t1693_ok rfl
noncomputable def t1696 : Tree := .node Tree.nil 5521187178 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1696_ok : t1696.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1695 : Tree := .node t1694 5521186934 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.loop 30) t1696
theorem t1695_ok : t1695.ok = true := Tree.ok_node (by decide +kernel) t1694_ok t1696_ok
noncomputable def t1698 : Tree := .node Tree.nil 5521369626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1698_ok : t1698.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1699 : Tree := .node t1698 5521381914 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t1699_ok : t1699.ok = true := Tree.ok_node (by decide +kernel) t1698_ok rfl
noncomputable def t1701 : Tree := .node Tree.nil 5521383786 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [0, 0] (.spine 3 30) Tree.nil
theorem t1701_ok : t1701.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1700 : Tree := .node t1699 5521383542 (.app (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1701
theorem t1700_ok : t1700.ok = true := Tree.ok_node (by decide +kernel) t1699_ok t1701_ok
noncomputable def t1697 : Tree := .node t1695 5521187226 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [0] (.spine 2 30) t1700
theorem t1697_ok : t1697.ok = true := Tree.ok_node (by decide +kernel) t1695_ok t1700_ok
noncomputable def t1703 : Tree := .node Tree.nil 5521412250 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1703_ok : t1703.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1704 : Tree := .node t1703 5521412570 (.app (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1704_ok : t1704.ok = true := Tree.ok_node (by decide +kernel) t1703_ok rfl
noncomputable def t1706 : Tree := .node Tree.nil 5521413738 (.app (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1706_ok : t1706.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1705 : Tree := .node t1704 5521413546 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1706
theorem t1705_ok : t1705.ok = true := Tree.ok_node (by decide +kernel) t1704_ok t1706_ok
noncomputable def t1708 : Tree := .node Tree.nil 5521414506 (.app (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t1708_ok : t1708.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1710 : Tree := .node Tree.nil 5644884506 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1710_ok : t1710.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1709 : Tree := .node t1708 5521414554 (.app (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1710
theorem t1709_ok : t1709.ok = true := Tree.ok_node (by decide +kernel) t1708_ok t1710_ok
noncomputable def t1707 : Tree := .node t1705 5521413786 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t1709
theorem t1707_ok : t1707.ok = true := Tree.ok_node (by decide +kernel) t1705_ok t1709_ok
noncomputable def t1702 : Tree := .node t1697 5521383834 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) t1707
theorem t1702_ok : t1702.ok = true := Tree.ok_node (by decide +kernel) t1697_ok t1707_ok
noncomputable def t1692 : Tree := .node t1683 5521123866 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.spine 1 30) t1702
theorem t1692_ok : t1692.ok = true := Tree.ok_node (by decide +kernel) t1683_ok t1702_ok
noncomputable def t1712 : Tree := .node Tree.nil 5664021018 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t1712_ok : t1712.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1713 : Tree := .node t1712 5664500250 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1713_ok : t1713.ok = true := Tree.ok_node (by decide +kernel) t1712_ok rfl
noncomputable def t1715 : Tree := .node Tree.nil 5664514166 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1715_ok : t1715.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1714 : Tree := .node t1713 5664512538 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1715
theorem t1714_ok : t1714.ok = true := Tree.ok_node (by decide +kernel) t1713_ok t1715_ok
noncomputable def t1717 : Tree := .node Tree.nil 5664514458 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1717_ok : t1717.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1718 : Tree := .node t1717 10739063322 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1718_ok : t1718.ok = true := Tree.ok_node (by decide +kernel) t1717_ok rfl
noncomputable def t1720 : Tree := .node Tree.nil 10745354778 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 3)))))) [] (.loop 30) Tree.nil
theorem t1720_ok : t1720.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1719 : Tree := .node t1718 10739736090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.lam (.app (.var 3) (.lam (.app (.var 0) (.var 0))))))))) [] (.loop 30) t1720
theorem t1719_ok : t1719.ok = true := Tree.ok_node (by decide +kernel) t1718_ok t1720_ok
noncomputable def t1716 : Tree := .node t1714 5664514410 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1719
theorem t1716_ok : t1716.ok = true := Tree.ok_node (by decide +kernel) t1714_ok t1719_ok
noncomputable def t1722 : Tree := .node Tree.nil 10746834458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 0) (.var 3)))))))) [] (.loop 30) Tree.nil
theorem t1722_ok : t1722.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1723 : Tree := .node t1722 10747506202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1723_ok : t1723.ok = true := Tree.ok_node (by decide +kernel) t1722_ok rfl
noncomputable def t1725 : Tree := .node Tree.nil 10752582042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1725_ok : t1725.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1724 : Tree := .node t1723 10751646234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) t1725
theorem t1724_ok : t1724.ok = true := Tree.ok_node (by decide +kernel) t1723_ok t1725_ok
noncomputable def t1727 : Tree := .node Tree.nil 10753372314 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 0)) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t1727_ok : t1727.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1729 : Tree := .node Tree.nil 10753607914 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t1729_ok : t1729.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1728 : Tree := .node t1727 10753607898 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t1729
theorem t1728_ok : t1728.ok = true := Tree.ok_node (by decide +kernel) t1727_ok t1729_ok
noncomputable def t1726 : Tree := .node t1724 10752694810 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t1728
theorem t1726_ok : t1726.ok = true := Tree.ok_node (by decide +kernel) t1724_ok t1728_ok
noncomputable def t1721 : Tree := .node t1716 10746719770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 3) (.var 0)))))))) [] (.sloop 1 16) t1726
theorem t1721_ok : t1721.ok = true := Tree.ok_node (by decide +kernel) t1716_ok t1726_ok
noncomputable def t1731 : Tree := .node Tree.nil 10763662874 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1731_ok : t1731.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1732 : Tree := .node t1731 10763725338 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.lam (.var 1))))) [] (.spine 1 30) Tree.nil
theorem t1732_ok : t1732.ok = true := Tree.ok_node (by decide +kernel) t1731_ok rfl
noncomputable def t1734 : Tree := .node Tree.nil 10763739498 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t1734_ok : t1734.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1733 : Tree := .node t1732 10763737626 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.spine 1 30) t1734
theorem t1733_ok : t1733.ok = true := Tree.ok_node (by decide +kernel) t1732_ok t1734_ok
noncomputable def t1736 : Tree := .node Tree.nil 10771396122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1736_ok : t1736.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1737 : Tree := .node t1736 10771953178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 3) (.var 1)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 3) (.var 1)))))))), (0, (.lam (.app (.ref 0) (.lam (.lam (.app (.ref 0) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t1737_ok : t1737.ok = true := Tree.ok_node (by decide +kernel) t1736_ok rfl
noncomputable def t1739 : Tree := .node Tree.nil 10772968986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 3))))))) [] (.loop 30) Tree.nil
theorem t1739_ok : t1739.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1738 : Tree := .node t1737 10772002330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 1) (.var 3)))))))) [] (.loop 30) t1739
theorem t1738_ok : t1738.ok = true := Tree.ok_node (by decide +kernel) t1737_ok t1739_ok
noncomputable def t1735 : Tree := .node t1733 10763739546 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) t1738
theorem t1735_ok : t1735.ok = true := Tree.ok_node (by decide +kernel) t1733_ok t1738_ok
noncomputable def t1741 : Tree := .node Tree.nil 10773386778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t1741_ok : t1741.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1742 : Tree := .node t1741 10773952026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t1742_ok : t1742.ok = true := Tree.ok_node (by decide +kernel) t1741_ok rfl
noncomputable def t1744 : Tree := .node Tree.nil 10774074906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 0) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t1744_ok : t1744.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1743 : Tree := .node t1742 10773976602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 2) (.var 0)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 2) (.var 0)))))))), (0, (.lam (.app (.ref 0) (.lam (.app (.var 0) (.app (.ref 0) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) t1744
theorem t1743_ok : t1743.ok = true := Tree.ok_node (by decide +kernel) t1742_ok t1744_ok
noncomputable def t1746 : Tree := .node Tree.nil 10774369818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 2)) (.var 0))))))) [0, 0, 0] (.loop 30) Tree.nil
theorem t1746_ok : t1746.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1748 : Tree := .node Tree.nil 10774541850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1748_ok : t1748.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1747 : Tree := .node t1746 10774480026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t1748
theorem t1747_ok : t1747.ok = true := Tree.ok_node (by decide +kernel) t1746_ok t1748_ok
noncomputable def t1745 : Tree := .node t1743 10774345242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 2) (.var 0)) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 2) (.var 0)) (.var 0))))))), (0, (.lam (.app (.ref 0) (.lam (.app (.app (.ref 0) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t1747
theorem t1745_ok : t1745.ok = true := Tree.ok_node (by decide +kernel) t1743_ok t1747_ok
noncomputable def t1740 : Tree := .node t1735 10773288474 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))))) [] (.loop 30) t1745
theorem t1740_ok : t1740.ok = true := Tree.ok_node (by decide +kernel) t1735_ok t1745_ok
noncomputable def t1730 : Tree := .node t1721 10753608090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t1740
theorem t1730_ok : t1730.ok = true := Tree.ok_node (by decide +kernel) t1721_ok t1740_ok
noncomputable def t1711 : Tree := .node t1692 5660875290 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t1730
theorem t1711_ok : t1711.ok = true := Tree.ok_node (by decide +kernel) t1692_ok t1730_ok
noncomputable def t1750 : Tree := .node Tree.nil 10774602090 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t1750_ok : t1750.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1751 : Tree := .node t1750 10774602138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t1751_ok : t1751.ok = true := Tree.ok_node (by decide +kernel) t1750_ok rfl
noncomputable def t1753 : Tree := .node Tree.nil 10774959642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 2))))))) [0, 0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t1753_ok : t1753.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1752 : Tree := .node t1751 10774803994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) t1753
theorem t1752_ok : t1752.ok = true := Tree.ok_node (by decide +kernel) t1751_ok t1753_ok
noncomputable def t1755 : Tree := .node Tree.nil 10774995306 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1755_ok : t1755.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1756 : Tree := .node t1755 10774995354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1756_ok : t1756.ok = true := Tree.ok_node (by decide +kernel) t1755_ok rfl
noncomputable def t1758 : Tree := .node Tree.nil 10775934490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1758_ok : t1758.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1757 : Tree := .node t1756 10775746074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0)))))) [] (.loop 30) t1758
theorem t1757_ok : t1757.ok = true := Tree.ok_node (by decide +kernel) t1756_ok t1758_ok
noncomputable def t1754 : Tree := .node t1752 10774995062 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) t1757
theorem t1754_ok : t1754.ok = true := Tree.ok_node (by decide +kernel) t1752_ok t1757_ok
noncomputable def t1760 : Tree := .node Tree.nil 10776812058 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1760_ok : t1760.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1761 : Tree := .node t1760 10777647642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.lam (.var 1)))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t1761_ok : t1761.ok = true := Tree.ok_node (by decide +kernel) t1760_ok rfl
noncomputable def t1763 : Tree := .node Tree.nil 10777747574 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t1763_ok : t1763.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1762 : Tree := .node t1761 10777687578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) t1763
theorem t1762_ok : t1762.ok = true := Tree.ok_node (by decide +kernel) t1761_ok t1763_ok
noncomputable def t1765 : Tree := .node Tree.nil 10777747866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [0] (.spine 1 30) Tree.nil
theorem t1765_ok : t1765.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1767 : Tree := .node Tree.nil 10780269082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 2) (.var 0)))))))) [0] .open5 Tree.nil
theorem t1767_ok : t1767.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1766 : Tree := .node t1765 10777860634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) t1767
theorem t1766_ok : t1766.ok = true := Tree.ok_node (by decide +kernel) t1765_ok t1767_ok
noncomputable def t1764 : Tree := .node t1762 10777747818 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [0, 0] (.spine 3 30) t1766
theorem t1764_ok : t1764.ok = true := Tree.ok_node (by decide +kernel) t1762_ok t1766_ok
noncomputable def t1759 : Tree := .node t1754 10776114714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t1764
theorem t1759_ok : t1759.ok = true := Tree.ok_node (by decide +kernel) t1754_ok t1764_ok
noncomputable def t1769 : Tree := .node Tree.nil 10780653082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1769_ok : t1769.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1770 : Tree := .node t1769 10780833306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1770_ok : t1770.ok = true := Tree.ok_node (by decide +kernel) t1769_ok rfl
noncomputable def t1772 : Tree := .node Tree.nil 10784432538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1772_ok : t1772.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1771 : Tree := .node t1770 10781095450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) t1772
theorem t1771_ok : t1771.ok = true := Tree.ok_node (by decide +kernel) t1770_ok t1772_ok
noncomputable def t1774 : Tree := .node Tree.nil 10784514458 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 0) (.var 1)) (.var 0)))))) [0] (.rcyc [0, 0, 0, 0, 1, 0, 1] []) Tree.nil
theorem t1774_ok : t1774.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1775 : Tree := .node t1774 10784825754 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1775_ok : t1775.ok = true := Tree.ok_node (by decide +kernel) t1774_ok rfl
noncomputable def t1777 : Tree := .node Tree.nil 10785003162 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1777_ok : t1777.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1776 : Tree := .node t1775 10784842138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1777
theorem t1776_ok : t1776.ok = true := Tree.ok_node (by decide +kernel) t1775_ok t1777_ok
noncomputable def t1773 : Tree := .node t1771 10784448922 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.var 0)))))) [0, 0, 0, 0, 0] (.rcyc [1, 0, 0, 0, 0, 0] [0]) t1776
theorem t1773_ok : t1773.ok = true := Tree.ok_node (by decide +kernel) t1771_ok t1776_ok
noncomputable def t1779 : Tree := .node Tree.nil 10785003930 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1779_ok : t1779.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1780 : Tree := .node t1779 10785235354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1780_ok : t1780.ok = true := Tree.ok_node (by decide +kernel) t1779_ok rfl
noncomputable def t1782 : Tree := .node Tree.nil 10786087322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0] (.rcyc [0, 0, 0, 0, 1, 1] []) Tree.nil
theorem t1782_ok : t1782.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1781 : Tree := .node t1780 10785265306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))) [] (.reg [(1, (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 2))), (0, (.app (.lam (.app (.var 0) (.app (.ref 1) (.var 0)))) (.ref 2))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 2) (.ref 3))), (0, (.app (.lam (.app (.var 0) (.app (.ref 1) (.var 0)))) (.ref 3))), (4, (.app (.ref 1) (.ref 3))), (0, (.app (.ref 3) (.ref 4))), (0, (.app (.lam (.app (.var 0) (.app (.ref 2) (.var 0)))) (.ref 4))), (5, (.app (.ref 2) (.ref 4))), (0, (.app (.ref 4) (.ref 5))), (0, (.app (.lam (.app (.var 0) (.app (.ref 3) (.var 0)))) (.ref 5))), (6, (.app (.ref 3) (.ref 5))), (0, (.app (.ref 5) (.ref 6))), (0, (.app (.app (.lam (.app (.var 0) (.app (.ref 1) (.var 0)))) (.ref 4)) (.ref 6))), (4, (.app (.ref 1) (.ref 4))), (0, (.app (.app (.ref 4) (.ref 4)) (.ref 6))), (0, (.app (.lam (.app (.var 0) (.app (.ref 4) (.var 0)))) (.ref 5))), (0, (.app (.app (.lam (.app (.var 0) (.app (.ref 3) (.var 0)))) (.ref 4)) (.ref 6))), (0, (.app (.app (.lam (.app (.var 0) (.app (.ref 4) (.var 0)))) (.ref 4)) (.ref 6))), (6, (.app (.ref 4) (.ref 5))), (7, (.app (.ref 3) (.ref 4))), (0, (.app (.app (.ref 4) (.ref 7)) (.ref 6))), (7, (.app (.ref 4) (.ref 4))), (0, (.app (.app (.lam (.app (.var 0) (.app (.ref 3) (.var 0)))) (.ref 7)) (.ref 6))), (0, (.app (.app (.lam (.app (.var 0) (.app (.ref 4) (.var 0)))) (.ref 7)) (.ref 6))), (6, (.app (.ref 3) (.ref 7))), (0, (.app (.app (.ref 7) (.ref 6)) (.ref 6))), (6, (.app (.ref 4) (.ref 7)))] [] 0) t1782
theorem t1781_ok : t1781.ok = true := Tree.ok_node (by decide +kernel) t1780_ok t1782_ok
noncomputable def t1784 : Tree := .node Tree.nil 10786283930 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1784_ok : t1784.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1786 : Tree := .node Tree.nil 10786478618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1786_ok : t1786.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1785 : Tree := .node t1784 10786313882 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))) [] (.sloop 1 16) t1786
theorem t1785_ok : t1785.ok = true := Tree.ok_node (by decide +kernel) t1784_ok t1786_ok
noncomputable def t1783 : Tree := .node t1781 10786099354 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.var 1)))))) [0] (.rcyc [0, 0, 1, 0] []) t1785
theorem t1783_ok : t1783.ok = true := Tree.ok_node (by decide +kernel) t1781_ok t1785_ok
noncomputable def t1778 : Tree := .node t1773 10785003882 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) [] (.loop 30) t1783
theorem t1778_ok : t1778.ok = true := Tree.ok_node (by decide +kernel) t1773_ok t1783_ok
noncomputable def t1768 : Tree := .node t1759 10780367386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 0) (.var 2)))))))) [0, 0, 0, 1] (.rcyc [0, 0, 1, 0, 0] []) t1778
theorem t1768_ok : t1768.ok = true := Tree.ok_node (by decide +kernel) t1759_ok t1778_ok
noncomputable def t1788 : Tree := .node Tree.nil 10786506986 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1, 0, 0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t1788_ok : t1788.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1789 : Tree := .node t1788 10786507370 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1, 0, 0, 0, 0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t1789_ok : t1789.ok = true := Tree.ok_node (by decide +kernel) t1788_ok rfl
noncomputable def t1791 : Tree := .node Tree.nil 10786538650 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1791_ok : t1791.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1790 : Tree := .node t1789 10786507930 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0] (.rcyc [0, 0, 1, 0] []) t1791
theorem t1790_ok : t1790.ok = true := Tree.ok_node (by decide +kernel) t1789_ok t1791_ok
noncomputable def t1793 : Tree := .node Tree.nil 10790073882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 2) (.var 0)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t1793_ok : t1793.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1794 : Tree := .node t1793 10790098458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 2)))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1794_ok : t1794.ok = true := Tree.ok_node (by decide +kernel) t1793_ok rfl
noncomputable def t1796 : Tree := .node Tree.nil 10790270490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1796_ok : t1796.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1795 : Tree := .node t1794 10790177946 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t1796
theorem t1795_ok : t1795.ok = true := Tree.ok_node (by decide +kernel) t1794_ok t1796_ok
noncomputable def t1792 : Tree := .node t1790 10789953946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0))))) [] (.loop 30) t1795
theorem t1792_ok : t1792.ok = true := Tree.ok_node (by decide +kernel) t1790_ok t1795_ok
noncomputable def t1798 : Tree := .node Tree.nil 10790723994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t1798_ok : t1798.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1799 : Tree := .node t1798 10790740378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0))))) [] (.reg [(1, (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.app (.ref 1) (.var 0))) (.var 0))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 2)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.app (.ref 2) (.var 0))) (.var 0))) (.ref 1))), (2, (.app (.ref 2) (.ref 1)))] [] 0) Tree.nil
theorem t1799_ok : t1799.ok = true := Tree.ok_node (by decide +kernel) t1798_ok rfl
noncomputable def t1801 : Tree := .node Tree.nil 10791117210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1801_ok : t1801.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1800 : Tree := .node t1799 10790805914 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.var 0))))) [] (.reg [(1, (.lam (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.var 0))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.ref 1))) (.var 0))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 2)) (.ref 1))), (0, (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.ref 2))) (.var 0))) (.ref 1))), (2, (.app (.ref 1) (.ref 2)))] [] 0) t1801
theorem t1800_ok : t1800.ok = true := Tree.ok_node (by decide +kernel) t1799_ok t1801_ok
noncomputable def t1803 : Tree := .node Tree.nil 10791161462 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1803_ok : t1803.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1805 : Tree := .node Tree.nil 10791294570 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1805_ok : t1805.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1804 : Tree := .node t1803 10791170586 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t1805
theorem t1804_ok : t1804.ok = true := Tree.ok_node (by decide +kernel) t1803_ok t1805_ok
noncomputable def t1802 : Tree := .node t1800 10791133594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.var 0))))) [] (.loop 30) t1804
theorem t1802_ok : t1802.ok = true := Tree.ok_node (by decide +kernel) t1800_ok t1804_ok
noncomputable def t1797 : Tree := .node t1792 10790274634 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) t1802
theorem t1797_ok : t1797.ok = true := Tree.ok_node (by decide +kernel) t1792_ok t1802_ok
noncomputable def t1807 : Tree := .node Tree.nil 10791295338 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1807_ok : t1807.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1808 : Tree := .node t1807 10791295386 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1808_ok : t1808.ok = true := Tree.ok_node (by decide +kernel) t1807_ok rfl
noncomputable def t1810 : Tree := .node Tree.nil 10791530650 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1810_ok : t1810.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1809 : Tree := .node t1808 10791526810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))))) [] (.loop 30) t1810
theorem t1809_ok : t1809.ok = true := Tree.ok_node (by decide +kernel) t1808_ok t1810_ok
noncomputable def t1812 : Tree := .node Tree.nil 10791556714 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1812_ok : t1812.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1813 : Tree := .node t1812 10791556762 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1813_ok : t1813.ok = true := Tree.ok_node (by decide +kernel) t1812_ok rfl
noncomputable def t1815 : Tree := .node Tree.nil 10791557482 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1815_ok : t1815.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1814 : Tree := .node t1813 10791557386 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t1815
theorem t1814_ok : t1814.ok = true := Tree.ok_node (by decide +kernel) t1813_ok t1815_ok
noncomputable def t1811 : Tree := .node t1809 10791552822 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t1814
theorem t1811_ok : t1811.ok = true := Tree.ok_node (by decide +kernel) t1809_ok t1814_ok
noncomputable def t1817 : Tree := .node Tree.nil 10791618778 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1817_ok : t1817.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1818 : Tree := .node t1817 10791618794 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1818_ok : t1818.ok = true := Tree.ok_node (by decide +kernel) t1817_ok rfl
noncomputable def t1820 : Tree := .node Tree.nil 10791619178 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1820_ok : t1820.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1819 : Tree := .node t1818 10791618970 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t1820
theorem t1819_ok : t1819.ok = true := Tree.ok_node (by decide +kernel) t1818_ok t1820_ok
noncomputable def t1822 : Tree := .node Tree.nil 10791990902 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1822_ok : t1822.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1824 : Tree := .node Tree.nil 10792088730 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1824_ok : t1824.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1823 : Tree := .node t1822 10791992118 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1824
theorem t1823_ok : t1823.ok = true := Tree.ok_node (by decide +kernel) t1822_ok t1824_ok
noncomputable def t1821 : Tree := .node t1819 10791619738 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t1823
theorem t1821_ok : t1821.ok = true := Tree.ok_node (by decide +kernel) t1819_ok t1823_ok
noncomputable def t1816 : Tree := .node t1811 10791557530 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t1821
theorem t1816_ok : t1816.ok = true := Tree.ok_node (by decide +kernel) t1811_ok t1821_ok
noncomputable def t1806 : Tree := .node t1797 10791294618 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) t1816
theorem t1806_ok : t1806.ok = true := Tree.ok_node (by decide +kernel) t1797_ok t1816_ok
noncomputable def t1787 : Tree := .node t1768 10786506970 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1, 0] []) t1806
theorem t1787_ok : t1787.ok = true := Tree.ok_node (by decide +kernel) t1768_ok t1806_ok
noncomputable def t1749 : Tree := .node t1711 10774601846 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.sloop 1 16) t1787
theorem t1749_ok : t1749.ok = true := Tree.ok_node (by decide +kernel) t1711_ok t1787_ok
noncomputable def t1673 : Tree := .node t1597 5478179898 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t1749
theorem t1673_ok : t1673.ok = true := Tree.ok_node (by decide +kernel) t1597_ok t1749_ok
noncomputable def t1521 : Tree := .node t1369 5474197914 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0] (.spine 1 30) t1673
theorem t1521_ok : t1521.ok = true := Tree.ok_node (by decide +kernel) t1369_ok t1673_ok
noncomputable def t1826 : Tree := .node Tree.nil 10792113306 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1826_ok : t1826.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1827 : Tree := .node t1826 10792114714 (.app (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1827_ok : t1827.ok = true := Tree.ok_node (by decide +kernel) t1826_ok rfl
noncomputable def t1829 : Tree := .node Tree.nil 10792129050 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t1829_ok : t1829.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1828 : Tree := .node t1827 10792114762 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t1829
theorem t1828_ok : t1828.ok = true := Tree.ok_node (by decide +kernel) t1827_ok t1829_ok
noncomputable def t1831 : Tree := .node Tree.nil 10797348378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.lam (.var 0))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1831_ok : t1831.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1832 : Tree := .node t1831 10797408666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1832_ok : t1832.ok = true := Tree.ok_node (by decide +kernel) t1831_ok rfl
noncomputable def t1834 : Tree := .node Tree.nil 10797504026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.lam (.var 1)))) (.var 1))))) [0, 0, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t1834_ok : t1834.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1833 : Tree := .node t1832 10797428890 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1))))) [] (.loop 30) t1834
theorem t1833_ok : t1833.ok = true := Tree.ok_node (by decide +kernel) t1832_ok t1834_ok
noncomputable def t1830 : Tree := .node t1828 10797232282 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.lam (.var 0)))) (.var 1))))) [] (.loop 30) t1833
theorem t1830_ok : t1830.ok = true := Tree.ok_node (by decide +kernel) t1828_ok t1833_ok
noncomputable def t1836 : Tree := .node Tree.nil 10797625498 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1836_ok : t1836.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1837 : Tree := .node t1836 10797818266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1837_ok : t1837.ok = true := Tree.ok_node (by decide +kernel) t1836_ok rfl
noncomputable def t1839 : Tree := .node Tree.nil 10797848218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1839_ok : t1839.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1838 : Tree := .node t1837 10797848170 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0, 0, 1] (.loop 30) t1839
theorem t1838_ok : t1838.ok = true := Tree.ok_node (by decide +kernel) t1837_ok t1839_ok
noncomputable def t1841 : Tree := .node Tree.nil 10797848986 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1841_ok : t1841.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1843 : Tree := .node Tree.nil 10797910426 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1843_ok : t1843.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1842 : Tree := .node t1841 10797908598 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t1843
theorem t1842_ok : t1842.ok = true := Tree.ok_node (by decide +kernel) t1841_ok t1843_ok
noncomputable def t1840 : Tree := .node t1838 10797848938 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t1842
theorem t1840_ok : t1840.ok = true := Tree.ok_node (by decide +kernel) t1838_ok t1842_ok
noncomputable def t1835 : Tree := .node t1830 10797621658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))))) [0, 0, 0, 0, 0, 0, 0] (.spine 1 30) t1840
theorem t1835_ok : t1835.ok = true := Tree.ok_node (by decide +kernel) t1830_ok t1840_ok
noncomputable def t1845 : Tree := .node Tree.nil 10797911194 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1845_ok : t1845.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1846 : Tree := .node t1845 10798072986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1846_ok : t1846.ok = true := Tree.ok_node (by decide +kernel) t1845_ok rfl
noncomputable def t1848 : Tree := .node Tree.nil 10799293398 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1848_ok : t1848.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1847 : Tree := .node t1846 10799293302 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1848
theorem t1847_ok : t1847.ok = true := Tree.ok_node (by decide +kernel) t1846_ok t1848_ok
noncomputable def t1850 : Tree := .node Tree.nil 10799317402 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1850_ok : t1850.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1851 : Tree := .node t1850 10799317946 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1851_ok : t1851.ok = true := Tree.ok_node (by decide +kernel) t1850_ok rfl
noncomputable def t1853 : Tree := .node Tree.nil 10799319898 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1853_ok : t1853.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1852 : Tree := .node t1851 10799317978 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1853
theorem t1852_ok : t1852.ok = true := Tree.ok_node (by decide +kernel) t1851_ok t1853_ok
noncomputable def t1849 : Tree := .node t1847 10799294070 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1852
theorem t1849_ok : t1849.ok = true := Tree.ok_node (by decide +kernel) t1847_ok t1852_ok
noncomputable def t1855 : Tree := .node Tree.nil 10799319978 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1855_ok : t1855.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1856 : Tree := .node t1855 10799320282 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1856_ok : t1856.ok = true := Tree.ok_node (by decide +kernel) t1855_ok rfl
noncomputable def t1858 : Tree := .node Tree.nil 10799320474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1858_ok : t1858.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1857 : Tree := .node t1856 10799320298 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1858
theorem t1857_ok : t1857.ok = true := Tree.ok_node (by decide +kernel) t1856_ok t1858_ok
noncomputable def t1860 : Tree := .node Tree.nil 10799320730 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1860_ok : t1860.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1862 : Tree := .node Tree.nil 10799323546 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1862_ok : t1862.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1861 : Tree := .node t1860 10799323498 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1862
theorem t1861_ok : t1861.ok = true := Tree.ok_node (by decide +kernel) t1860_ok t1862_ok
noncomputable def t1859 : Tree := .node t1857 10799320682 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 0] (.loop 30) t1861
theorem t1859_ok : t1859.ok = true := Tree.ok_node (by decide +kernel) t1857_ok t1861_ok
noncomputable def t1854 : Tree := .node t1849 10799319914 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1859
theorem t1854_ok : t1854.ok = true := Tree.ok_node (by decide +kernel) t1849_ok t1859_ok
noncomputable def t1844 : Tree := .node t1835 10797910634 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t1854
theorem t1844_ok : t1844.ok = true := Tree.ok_node (by decide +kernel) t1835_ok t1854_ok
noncomputable def t1864 : Tree := .node Tree.nil 10799326122 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1864_ok : t1864.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1865 : Tree := .node t1864 10799326826 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1865_ok : t1865.ok = true := Tree.ok_node (by decide +kernel) t1864_ok rfl
noncomputable def t1867 : Tree := .node Tree.nil 10799329898 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1867_ok : t1867.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1866 : Tree := .node t1865 10799326874 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1867
theorem t1866_ok : t1866.ok = true := Tree.ok_node (by decide +kernel) t1865_ok t1867_ok
noncomputable def t1869 : Tree := .node Tree.nil 10799335658 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1869_ok : t1869.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1870 : Tree := .node t1869 10799335834 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t1870_ok : t1870.ok = true := Tree.ok_node (by decide +kernel) t1869_ok rfl
noncomputable def t1872 : Tree := .node Tree.nil 10813495834 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.lam (.var 0)))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1872_ok : t1872.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1871 : Tree := .node t1870 10799336602 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1872
theorem t1871_ok : t1871.ok = true := Tree.ok_node (by decide +kernel) t1870_ok t1872_ok
noncomputable def t1868 : Tree := .node t1866 10799335642 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1871
theorem t1868_ok : t1868.ok = true := Tree.ok_node (by decide +kernel) t1866_ok t1871_ok
noncomputable def t1874 : Tree := .node Tree.nil 10813544986 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t1874_ok : t1874.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1875 : Tree := .node t1874 10813598234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.lam (.var 0)))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t1875_ok : t1875.ok = true := Tree.ok_node (by decide +kernel) t1874_ok rfl
noncomputable def t1877 : Tree := .node Tree.nil 10813755546 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t1877_ok : t1877.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1876 : Tree := .node t1875 10813741594 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t1877
theorem t1876_ok : t1876.ok = true := Tree.ok_node (by decide +kernel) t1875_ok t1877_ok
noncomputable def t1879 : Tree := .node Tree.nil 10813770346 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t1879_ok : t1879.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1881 : Tree := .node Tree.nil 10842565146 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t1881_ok : t1881.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1880 : Tree := .node t1879 10813770906 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t1881
theorem t1880_ok : t1880.ok = true := Tree.ok_node (by decide +kernel) t1879_ok t1881_ok
noncomputable def t1878 : Tree := .node t1876 10813770138 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t1880
theorem t1878_ok : t1878.ok = true := Tree.ok_node (by decide +kernel) t1876_ok t1880_ok
noncomputable def t1873 : Tree := .node t1868 10813499930 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.lam (.var 0)))) [] (.loop 30) t1878
theorem t1873_ok : t1873.ok = true := Tree.ok_node (by decide +kernel) t1868_ok t1878_ok
noncomputable def t1883 : Tree := .node Tree.nil 10842703002 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t1883_ok : t1883.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1884 : Tree := .node t1883 10842872346 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t1884_ok : t1884.ok = true := Tree.ok_node (by decide +kernel) t1883_ok rfl
noncomputable def t1886 : Tree := .node Tree.nil 10872134170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 3)))))))) [] (.loop 30) Tree.nil
theorem t1886_ok : t1886.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1885 : Tree := .node t1884 10871740954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 1))))))))) [] (.loop 30) t1886
theorem t1885_ok : t1885.ok = true := Tree.ok_node (by decide +kernel) t1884_ok t1886_ok
noncomputable def t1888 : Tree := .node Tree.nil 10872592922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1888_ok : t1888.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1889 : Tree := .node t1888 10872650266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.lam (.app (.var 3) (.var 2)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.lam (.app (.var 3) (.var 2)))))))), (0, (.lam (.lam (.lam (.app (.ref 0) (.var 2)))))), (0, (.lam (.lam (.app (.ref 0) (.ref 0))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t1889_ok : t1889.ok = true := Tree.ok_node (by decide +kernel) t1888_ok rfl
noncomputable def t1891 : Tree := .node Tree.nil 10873301530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1891_ok : t1891.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1890 : Tree := .node t1889 10872666650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.lam (.app (.var 2) (.var 3)))))))) [] (.loop 30) t1891
theorem t1890_ok : t1890.ok = true := Tree.ok_node (by decide +kernel) t1889_ok t1891_ok
noncomputable def t1887 : Tree := .node t1885 10872527386 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 1) (.var 0)))))))) [] (.loop 30) t1890
theorem t1887_ok : t1887.ok = true := Tree.ok_node (by decide +kernel) t1885_ok t1890_ok
noncomputable def t1893 : Tree := .node Tree.nil 10873315446 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [0, 0] (.loop 30) Tree.nil
theorem t1893_ok : t1893.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1894 : Tree := .node t1893 10873315690 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1894_ok : t1894.ok = true := Tree.ok_node (by decide +kernel) t1893_ok rfl
noncomputable def t1896 : Tree := .node Tree.nil 10873952794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))))) [] (.loop 30) Tree.nil
theorem t1896_ok : t1896.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1895 : Tree := .node t1894 10873315738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [0] (.spine 1 30) t1896
theorem t1895_ok : t1895.ok = true := Tree.ok_node (by decide +kernel) t1894_ok t1896_ok
noncomputable def t1898 : Tree := .node Tree.nil 10874165786 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1898_ok : t1898.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1900 : Tree := .node Tree.nil 10874710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 0) (.app (.var 2) (.var 1)))))))) [0] .open6 Tree.nil
theorem t1900_ok : t1900.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1899 : Tree := .node t1898 10874706458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))))) [] (.loop 30) t1900
theorem t1899_ok : t1899.ok = true := Tree.ok_node (by decide +kernel) t1898_ok t1900_ok
noncomputable def t1897 : Tree := .node t1895 10874100250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.lam (.var 0)))))))) [] (.loop 30) t1899
theorem t1897_ok : t1897.ok = true := Tree.ok_node (by decide +kernel) t1895_ok t1899_ok
noncomputable def t1892 : Tree := .node t1887 10873313818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) t1897
theorem t1892_ok : t1892.ok = true := Tree.ok_node (by decide +kernel) t1887_ok t1897_ok
noncomputable def t1882 : Tree := .node t1873 10842577434 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.lam (.var 1)))) [] (.spine 1 30) t1892
theorem t1882_ok : t1882.ok = true := Tree.ok_node (by decide +kernel) t1873_ok t1892_ok
noncomputable def t1863 : Tree := .node t1844 10799326058 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t1882
theorem t1863_ok : t1863.ok = true := Tree.ok_node (by decide +kernel) t1844_ok t1882_ok
noncomputable def t1902 : Tree := .node Tree.nil 10875025946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.app (.var 2) (.var 1)) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t1902_ok : t1902.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1903 : Tree := .node t1902 10875034138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.app (.var 1) (.var 2)) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1903_ok : t1903.ok = true := Tree.ok_node (by decide +kernel) t1902_ok rfl
noncomputable def t1905 : Tree := .node Tree.nil 10875542042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1905_ok : t1905.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1904 : Tree := .node t1903 10875427354 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))))) [] (.loop 30) t1905
theorem t1904_ok : t1904.ok = true := Tree.ok_node (by decide +kernel) t1903_ok t1905_ok
noncomputable def t1907 : Tree := .node Tree.nil 10875543914 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t1907_ok : t1907.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1908 : Tree := .node t1907 10875543962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t1908_ok : t1908.ok = true := Tree.ok_node (by decide +kernel) t1907_ok rfl
noncomputable def t1910 : Tree := .node Tree.nil 10875674742 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1910_ok : t1910.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1909 : Tree := .node t1908 10875673114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) t1910
theorem t1909_ok : t1909.ok = true := Tree.ok_node (by decide +kernel) t1908_ok t1910_ok
noncomputable def t1906 : Tree := .node t1904 10875543670 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.lam (.app (.var 1) (.var 1))))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.app (.ref 0) (.ref 0)))), (0, (.lam (.lam (.app (.ref 0) (.var 1)))))] 0) t1909
theorem t1906_ok : t1906.ok = true := Tree.ok_node (by decide +kernel) t1904_ok t1909_ok
noncomputable def t1912 : Tree := .node Tree.nil 10875675034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1912_ok : t1912.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1913 : Tree := .node t1912 10876410394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.lam (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1913_ok : t1913.ok = true := Tree.ok_node (by decide +kernel) t1912_ok rfl
noncomputable def t1915 : Tree := .node Tree.nil 10876459546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1915_ok : t1915.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1914 : Tree := .node t1913 10876414490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.lam (.var 0)))))) [] (.loop 30) t1915
theorem t1914_ok : t1914.ok = true := Tree.ok_node (by decide +kernel) t1913_ok t1915_ok
noncomputable def t1917 : Tree := .node Tree.nil 10876670106 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1917_ok : t1917.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1919 : Tree := .node Tree.nil 10876684522 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1919_ok : t1919.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1918 : Tree := .node t1917 10876684506 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) t1919
theorem t1918_ok : t1918.ok = true := Tree.ok_node (by decide +kernel) t1917_ok t1919_ok
noncomputable def t1916 : Tree := .node t1914 10876656154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.spine 2 30) t1918
theorem t1916_ok : t1916.ok = true := Tree.ok_node (by decide +kernel) t1914_ok t1918_ok
noncomputable def t1911 : Tree := .node t1906 10875674986 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) t1916
theorem t1911_ok : t1911.ok = true := Tree.ok_node (by decide +kernel) t1906_ok t1916_ok
noncomputable def t1921 : Tree := .node Tree.nil 10878216730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1921_ok : t1921.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1922 : Tree := .node t1921 10878229018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1922_ok : t1922.ok = true := Tree.ok_node (by decide +kernel) t1921_ok rfl
noncomputable def t1924 : Tree := .node Tree.nil 10878523930 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t1924_ok : t1924.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1923 : Tree := .node t1922 10878354586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0] (.spine 1 30) t1924
theorem t1923_ok : t1923.ok = true := Tree.ok_node (by decide +kernel) t1922_ok t1924_ok
noncomputable def t1926 : Tree := .node Tree.nil 10880346650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1926_ok : t1926.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1927 : Tree := .node t1926 10880391706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t1927_ok : t1927.ok = true := Tree.ok_node (by decide +kernel) t1926_ok rfl
noncomputable def t1929 : Tree := .node Tree.nil 10880457242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1929_ok : t1929.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1928 : Tree := .node t1927 10880444954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))))) [] (.loop 30) t1929
theorem t1928_ok : t1928.ok = true := Tree.ok_node (by decide +kernel) t1927_ok t1929_ok
noncomputable def t1925 : Tree := .node t1923 10880342554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.lam (.var 0)))))))) [] (.reg [(1, (.lam (.var 0))), (2, (.lam (.ref 1))), (3, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.ref 2)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 3))), (0, (.app (.ref 3) (.ref 3))), (3, (.lam (.app (.app (.ref 3) (.var 0)) (.ref 2))))] [] 0) t1928
theorem t1925_ok : t1925.ok = true := Tree.ok_node (by decide +kernel) t1923_ok t1928_ok
noncomputable def t1931 : Tree := .node Tree.nil 10880997914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1931_ok : t1931.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1932 : Tree := .node t1931 10881002010 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 1)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 1)))))))), (0, (.lam (.app (.var 0) (.lam (.app (.ref 0) (.var 1)))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t1932_ok : t1932.ok = true := Tree.ok_node (by decide +kernel) t1931_ok rfl
noncomputable def t1934 : Tree := .node Tree.nil 10881034778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t1934_ok : t1934.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1933 : Tree := .node t1932 10881030682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2)))))))) [] (.loop 30) t1934
theorem t1933_ok : t1933.ok = true := Tree.ok_node (by decide +kernel) t1932_ok t1934_ok
noncomputable def t1936 : Tree := .node Tree.nil 10881915418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 2))))))) [] (.reg [(1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 2))))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.lam (.ref 1))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.ref 2))))] [] 0) Tree.nil
theorem t1936_ok : t1936.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1938 : Tree := .node Tree.nil 10881964570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t1938_ok : t1938.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1937 : Tree := .node t1936 10881919514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 2))))))) [] (.loop 30) t1938
theorem t1937_ok : t1937.ok = true := Tree.ok_node (by decide +kernel) t1936_ok t1938_ok
noncomputable def t1935 : Tree := .node t1933 10881718810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1))))))) [] (.loop 30) t1937
theorem t1935_ok : t1935.ok = true := Tree.ok_node (by decide +kernel) t1933_ok t1937_ok
noncomputable def t1930 : Tree := .node t1925 10880932378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0)))))))) [] (.sloop 1 16) t1935
theorem t1930_ok : t1930.ok = true := Tree.ok_node (by decide +kernel) t1925_ok t1935_ok
noncomputable def t1920 : Tree := .node t1911 10876684698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) t1930
theorem t1920_ok : t1920.ok = true := Tree.ok_node (by decide +kernel) t1911_ok t1930_ok
noncomputable def t1940 : Tree := .node Tree.nil 10882603546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 2)))))))) [] (.sloop 2 16) Tree.nil
theorem t1940_ok : t1940.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1941 : Tree := .node t1940 10882607642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.lam (.var 2)))))))) [] (.sloop 1 16) Tree.nil
theorem t1941_ok : t1941.ok = true := Tree.ok_node (by decide +kernel) t1940_ok rfl
noncomputable def t1943 : Tree := .node Tree.nil 10883000858 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t1943_ok : t1943.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1942 : Tree := .node t1941 10882996762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.spine 1 30) t1943
theorem t1942_ok : t1942.ok = true := Tree.ok_node (by decide +kernel) t1941_ok t1943_ok
noncomputable def t1945 : Tree := .node Tree.nil 10883082778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t1945_ok : t1945.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1946 : Tree := .node t1945 10883389978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t1946_ok : t1946.ok = true := Tree.ok_node (by decide +kernel) t1945_ok rfl
noncomputable def t1948 : Tree := .node Tree.nil 10883410458 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 1)) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1948_ok : t1948.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1947 : Tree := .node t1946 10883394074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 1) (.var 0)) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.app (.ref 0) (.var 0)) (.var 0)))))] 0) t1948
theorem t1947_ok : t1947.ok = true := Tree.ok_node (by decide +kernel) t1946_ok t1948_ok
noncomputable def t1944 : Tree := .node t1942 10883017242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 0)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 0)))))))), (0, (.lam (.app (.var 0) (.app (.var 0) (.app (.ref 0) (.var 0))))))] 0) t1947
theorem t1944_ok : t1944.ok = true := Tree.ok_node (by decide +kernel) t1942_ok t1947_ok
noncomputable def t1950 : Tree := .node Tree.nil 10883492378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1950_ok : t1950.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1951 : Tree := .node t1950 10883537434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t1951_ok : t1951.ok = true := Tree.ok_node (by decide +kernel) t1950_ok rfl
noncomputable def t1953 : Tree := .node Tree.nil 10883539306 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t1953_ok : t1953.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1952 : Tree := .node t1951 10883539062 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0, 0] (.spine 1 30) t1953
theorem t1952_ok : t1952.ok = true := Tree.ok_node (by decide +kernel) t1951_ok t1953_ok
noncomputable def t1955 : Tree := .node Tree.nil 10883590682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t1955_ok : t1955.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1957 : Tree := .node Tree.nil 10883604598 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.lam (.app (.var 1) (.var 1))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.ref 0)))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t1957_ok : t1957.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1956 : Tree := .node t1955 10883602970 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.loop 30) t1957
theorem t1956_ok : t1956.ok = true := Tree.ok_node (by decide +kernel) t1955_ok t1957_ok
noncomputable def t1954 : Tree := .node t1952 10883539354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 2 30) t1956
theorem t1954_ok : t1954.ok = true := Tree.ok_node (by decide +kernel) t1952_ok t1956_ok
noncomputable def t1949 : Tree := .node t1944 10883488282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.app (.var 0) (.var 0)))))] 0) t1954
theorem t1949_ok : t1949.ok = true := Tree.ok_node (by decide +kernel) t1944_ok t1954_ok
noncomputable def t1959 : Tree := .node Tree.nil 10883604890 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t1959_ok : t1959.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1960 : Tree := .node t1959 10883803674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))))) [0, 0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t1960_ok : t1960.ok = true := Tree.ok_node (by decide +kernel) t1959_ok rfl
noncomputable def t1962 : Tree := .node Tree.nil 10883865114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t1962_ok : t1962.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1961 : Tree := .node t1960 10883852826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))))) [0, 0, 0, 0] (.spine 1 30) t1962
theorem t1961_ok : t1961.ok = true := Tree.ok_node (by decide +kernel) t1960_ok t1962_ok
noncomputable def t1964 : Tree := .node Tree.nil 10883866986 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1964_ok : t1964.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1965 : Tree := .node t1964 10883867034 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [0] (.spine 1 30) Tree.nil
theorem t1965_ok : t1965.ok = true := Tree.ok_node (by decide +kernel) t1964_ok rfl
noncomputable def t1967 : Tree := .node Tree.nil 10884962842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))))) [0, 0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t1967_ok : t1967.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1966 : Tree := .node t1965 10884864538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 0)))))) [] (.sloop 1 16) t1967
theorem t1966_ok : t1966.ok = true := Tree.ok_node (by decide +kernel) t1965_ok t1967_ok
noncomputable def t1963 : Tree := .node t1961 10883866742 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [0, 0] (.loop 30) t1966
theorem t1963_ok : t1963.ok = true := Tree.ok_node (by decide +kernel) t1961_ok t1966_ok
noncomputable def t1969 : Tree := .node Tree.nil 10884983322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 1))) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1969_ok : t1969.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1970 : Tree := .node t1969 10885061146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 1) (.var 0)) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.app (.ref 0) (.var 0)) (.var 0)) (.var 0))))] 0) Tree.nil
theorem t1970_ok : t1970.ok = true := Tree.ok_node (by decide +kernel) t1969_ok rfl
noncomputable def t1972 : Tree := .node Tree.nil 10885110298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1972_ok : t1972.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1971 : Tree := .node t1970 10885065242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 0) (.var 1)) (.var 0)) (.var 0)))))) [] (.loop 30) t1972
theorem t1971_ok : t1971.ok = true := Tree.ok_node (by decide +kernel) t1970_ok t1972_ok
noncomputable def t1974 : Tree := .node Tree.nil 10885112170 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) Tree.nil
theorem t1974_ok : t1974.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1976 : Tree := .node Tree.nil 10885163546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))))) [0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t1976_ok : t1976.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1975 : Tree := .node t1974 10885112218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t1976
theorem t1975_ok : t1975.ok = true := Tree.ok_node (by decide +kernel) t1974_ok t1976_ok
noncomputable def t1973 : Tree := .node t1971 10885111926 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.lam (.app (.var 1) (.var 1))))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.ref 0) (.ref 0)))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t1975
theorem t1973_ok : t1973.ok = true := Tree.ok_node (by decide +kernel) t1971_ok t1975_ok
noncomputable def t1968 : Tree := .node t1963 10884966938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 1) (.var 0))) (.var 0)))))), (0, (.lam (.app (.app (.var 0) (.app (.ref 0) (.var 0))) (.var 0))))] 0) t1973
theorem t1968_ok : t1968.ok = true := Tree.ok_node (by decide +kernel) t1963_ok t1973_ok
noncomputable def t1958 : Tree := .node t1949 10883604842 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) t1968
theorem t1958_ok : t1958.ok = true := Tree.ok_node (by decide +kernel) t1949_ok t1968_ok
noncomputable def t1939 : Tree := .node t1920 10882570778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 1)))))))) [] (.sloop 1 16) t1958
theorem t1939_ok : t1939.ok = true := Tree.ok_node (by decide +kernel) t1920_ok t1958_ok
noncomputable def t1901 : Tree := .node t1863 10874743322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 2)))))))) [0, 0] (.rcyc [0, 0, 0, 1, 0, 0, 1] []) t1939
theorem t1901_ok : t1901.ok = true := Tree.ok_node (by decide +kernel) t1863_ok t1939_ok
noncomputable def t1978 : Tree := .node Tree.nil 10885177462 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t1978_ok : t1978.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1979 : Tree := .node t1978 10885177706 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [0, 0] (.spine 1 30) Tree.nil
theorem t1979_ok : t1979.ok = true := Tree.ok_node (by decide +kernel) t1978_ok rfl
noncomputable def t1981 : Tree := .node Tree.nil 10885320858 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1981_ok : t1981.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1980 : Tree := .node t1979 10885177754 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) t1981
theorem t1980_ok : t1980.ok = true := Tree.ok_node (by decide +kernel) t1979_ok t1981_ok
noncomputable def t1983 : Tree := .node Tree.nil 10885533302 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1983_ok : t1983.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1984 : Tree := .node t1983 10885538202 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1984_ok : t1984.ok = true := Tree.ok_node (by decide +kernel) t1983_ok rfl
noncomputable def t1986 : Tree := .node Tree.nil 10885896730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t1986_ok : t1986.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1985 : Tree := .node t1984 10885884442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) t1986
theorem t1985_ok : t1985.ok = true := Tree.ok_node (by decide +kernel) t1984_ok t1986_ok
noncomputable def t1982 : Tree := .node t1980 10885532598 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t1985
theorem t1982_ok : t1982.ok = true := Tree.ok_node (by decide +kernel) t1980_ok t1985_ok
noncomputable def t1988 : Tree := .node Tree.nil 10885898602 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t1988_ok : t1988.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1989 : Tree := .node t1988 10885898650 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t1989_ok : t1989.ok = true := Tree.ok_node (by decide +kernel) t1988_ok rfl
noncomputable def t1991 : Tree := .node Tree.nil 10885924314 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0, 0, 1] (.sloop 1 16) Tree.nil
theorem t1991_ok : t1991.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1990 : Tree := .node t1989 10885923310 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t1991
theorem t1990_ok : t1990.ok = true := Tree.ok_node (by decide +kernel) t1989_ok t1991_ok
noncomputable def t1993 : Tree := .node Tree.nil 10885927066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1993_ok : t1993.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1995 : Tree := .node Tree.nil 10885928362 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1995_ok : t1995.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1994 : Tree := .node t1993 10885927386 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) t1995
theorem t1994_ok : t1994.ok = true := Tree.ok_node (by decide +kernel) t1993_ok t1995_ok
noncomputable def t1992 : Tree := .node t1990 10885924470 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t1994
theorem t1992_ok : t1992.ok = true := Tree.ok_node (by decide +kernel) t1990_ok t1994_ok
noncomputable def t1987 : Tree := .node t1982 10885898358 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [0, 0] (.loop 30) t1992
theorem t1987_ok : t1987.ok = true := Tree.ok_node (by decide +kernel) t1982_ok t1992_ok
noncomputable def t1997 : Tree := .node Tree.nil 10885928602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t1997_ok : t1997.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1998 : Tree := .node t1997 10885929322 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t1998_ok : t1998.ok = true := Tree.ok_node (by decide +kernel) t1997_ok rfl
noncomputable def t2000 : Tree := .node Tree.nil 10886634010 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2000_ok : t2000.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1999 : Tree := .node t1998 10885929370 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t2000
theorem t1999_ok : t1999.ok = true := Tree.ok_node (by decide +kernel) t1998_ok t2000_ok
noncomputable def t2002 : Tree := .node Tree.nil 10886687258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t2002_ok : t2002.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2003 : Tree := .node t2002 10886736410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t2003_ok : t2003.ok = true := Tree.ok_node (by decide +kernel) t2002_ok rfl
noncomputable def t2005 : Tree := .node Tree.nil 10886750326 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t2005_ok : t2005.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2004 : Tree := .node t2003 10886748698 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [] (.loop 30) t2005
theorem t2004_ok : t2004.ok = true := Tree.ok_node (by decide +kernel) t2003_ok t2005_ok
noncomputable def t2001 : Tree := .node t1999 10886638106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 1)))))) [] (.loop 30) t2004
theorem t2001_ok : t2001.ok = true := Tree.ok_node (by decide +kernel) t1999_ok t2004_ok
noncomputable def t2007 : Tree := .node Tree.nil 10886750618 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t2007_ok : t2007.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2008 : Tree := .node t2007 10886933018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2008_ok : t2008.ok = true := Tree.ok_node (by decide +kernel) t2007_ok rfl
noncomputable def t2010 : Tree := .node Tree.nil 10886946934 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t2010_ok : t2010.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2009 : Tree := .node t2008 10886945306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t2010
theorem t2009_ok : t2009.ok = true := Tree.ok_node (by decide +kernel) t2008_ok t2010_ok
noncomputable def t2012 : Tree := .node Tree.nil 10886947226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [0] (.spine 1 30) Tree.nil
theorem t2012_ok : t2012.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2014 : Tree := .node Tree.nil 10886972890 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t2014_ok : t2014.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2013 : Tree := .node t2012 10886971886 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t2014
theorem t2013_ok : t2013.ok = true := Tree.ok_node (by decide +kernel) t2012_ok t2014_ok
noncomputable def t2011 : Tree := .node t2009 10886947178 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [0, 0] (.spine 2 30) t2013
theorem t2011_ok : t2011.ok = true := Tree.ok_node (by decide +kernel) t2009_ok t2013_ok
noncomputable def t2006 : Tree := .node t2001 10886750570 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0, 0] (.spine 2 30) t2011
theorem t2006_ok : t2006.ok = true := Tree.ok_node (by decide +kernel) t2001_ok t2011_ok
noncomputable def t1996 : Tree := .node t1987 10885928554 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.sloop 1 16) t2006
theorem t1996_ok : t1996.ok = true := Tree.ok_node (by decide +kernel) t1987_ok t2006_ok
noncomputable def t2016 : Tree := .node Tree.nil 10886975642 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2016_ok : t2016.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2017 : Tree := .node t2016 10886975962 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2017_ok : t2017.ok = true := Tree.ok_node (by decide +kernel) t2016_ok rfl
noncomputable def t2019 : Tree := .node Tree.nil 10886977130 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2019_ok : t2019.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2018 : Tree := .node t2017 10886976938 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t2019
theorem t2018_ok : t2018.ok = true := Tree.ok_node (by decide +kernel) t2017_ok t2019_ok
noncomputable def t2021 : Tree := .node Tree.nil 10886977898 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2021_ok : t2021.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2022 : Tree := .node t2021 10886977946 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2022_ok : t2022.ok = true := Tree.ok_node (by decide +kernel) t2021_ok rfl
noncomputable def t2024 : Tree := .node Tree.nil 10887155866 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t2024_ok : t2024.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2023 : Tree := .node t2022 10887141914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 1)))))) [] (.reg [(1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 1))), (4, (.lam (.ref 3))), (0, (.app (.app (.ref 1) (.ref 2)) (.ref 4))), (5, (.lam (.ref 2))), (6, (.app (.ref 2) (.ref 2))), (7, (.lam (.ref 6))), (0, (.app (.app (.app (.ref 2) (.ref 5)) (.ref 7)) (.ref 4))), (0, (.app (.app (.ref 1) (.ref 7)) (.ref 4))), (8, (.lam (.ref 7))), (9, (.app (.ref 7) (.ref 7))), (10, (.lam (.ref 9))), (0, (.app (.app (.app (.ref 7) (.ref 8)) (.ref 10)) (.ref 4))), (0, (.app (.app (.ref 6) (.ref 10)) (.ref 4))), (11, (.lam (.ref 10))), (12, (.app (.ref 10) (.ref 10))), (10, (.lam (.ref 12))), (0, (.app (.app (.app (.ref 10) (.ref 11)) (.ref 10)) (.ref 4))), (0, (.app (.app (.ref 9) (.ref 10)) (.ref 4))), (0, (.app (.app (.ref 12) (.ref 10)) (.ref 4)))] [(6, 1), (9, 1), (12, 1)] 0) t2024
theorem t2023_ok : t2023.ok = true := Tree.ok_node (by decide +kernel) t2022_ok t2024_ok
noncomputable def t2020 : Tree := .node t2018 10886977178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t2023
theorem t2020_ok : t2020.ok = true := Tree.ok_node (by decide +kernel) t2018_ok t2023_ok
noncomputable def t2026 : Tree := .node Tree.nil 10887170282 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2026_ok : t2026.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2027 : Tree := .node t2026 10887170458 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2027_ok : t2027.ok = true := Tree.ok_node (by decide +kernel) t2026_ok rfl
noncomputable def t2029 : Tree := .node Tree.nil 10887171226 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2029_ok : t2029.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2028 : Tree := .node t2027 10887170666 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t2029
theorem t2028_ok : t2028.ok = true := Tree.ok_node (by decide +kernel) t2027_ok t2029_ok
noncomputable def t2031 : Tree := .node Tree.nil 10891710618 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t2031_ok : t2031.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2033 : Tree := .node Tree.nil 10891824758 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t2033_ok : t2033.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2032 : Tree := .node t2031 10891824054 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0, 0] (.spine 2 30) t2033
theorem t2032_ok : t2032.ok = true := Tree.ok_node (by decide +kernel) t2031_ok t2033_ok
noncomputable def t2030 : Tree := .node t2028 10890615322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.lam (.var 0))))) [] (.loop 30) t2032
theorem t2030_ok : t2030.ok = true := Tree.ok_node (by decide +kernel) t2028_ok t2032_ok
noncomputable def t2025 : Tree := .node t2020 10887170266 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t2030
theorem t2025_ok : t2025.ok = true := Tree.ok_node (by decide +kernel) t2020_ok t2030_ok
noncomputable def t2035 : Tree := .node Tree.nil 10897889818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2035_ok : t2035.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2036 : Tree := .node t2035 10897971738 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2036_ok : t2036.ok = true := Tree.ok_node (by decide +kernel) t2035_ok rfl
noncomputable def t2038 : Tree := .node Tree.nil 10898270746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2038_ok : t2038.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2037 : Tree := .node t2036 10898221594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 1))))) [] (.loop 30) t2038
theorem t2037_ok : t2037.ok = true := Tree.ok_node (by decide +kernel) t2036_ok t2038_ok
noncomputable def t2040 : Tree := .node Tree.nil 10898284662 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t2040_ok : t2040.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2041 : Tree := .node t2040 10898284906 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2041_ok : t2041.ok = true := Tree.ok_node (by decide +kernel) t2040_ok rfl
noncomputable def t2043 : Tree := .node Tree.nil 10898442778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2043_ok : t2043.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2042 : Tree := .node t2041 10898284954 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [0] (.spine 1 30) t2043
theorem t2042_ok : t2042.ok = true := Tree.ok_node (by decide +kernel) t2041_ok t2043_ok
noncomputable def t2039 : Tree := .node t2037 10898283034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) t2042
theorem t2039_ok : t2039.ok = true := Tree.ok_node (by decide +kernel) t2037_ok t2042_ok
noncomputable def t2045 : Tree := .node Tree.nil 10898479642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2045_ok : t2045.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2046 : Tree := .node t2045 10898481270 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t2046_ok : t2046.ok = true := Tree.ok_node (by decide +kernel) t2045_ok rfl
noncomputable def t2048 : Tree := .node Tree.nil 10898481562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t2048_ok : t2048.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2047 : Tree := .node t2046 10898481514 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 3 30) t2048
theorem t2047_ok : t2047.ok = true := Tree.ok_node (by decide +kernel) t2046_ok t2048_ok
noncomputable def t2050 : Tree := .node Tree.nil 10898507226 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t2050_ok : t2050.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2052 : Tree := .node Tree.nil 10898509978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) Tree.nil
theorem t2052_ok : t2052.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2051 : Tree := .node t2050 10898507382 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) t2052
theorem t2051_ok : t2051.ok = true := Tree.ok_node (by decide +kernel) t2050_ok t2052_ok
noncomputable def t2049 : Tree := .node t2047 10898506222 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0, 0] (.loop 30) t2051
theorem t2049_ok : t2049.ok = true := Tree.ok_node (by decide +kernel) t2047_ok t2051_ok
noncomputable def t2044 : Tree := .node t2039 10898467354 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t2049
theorem t2044_ok : t2044.ok = true := Tree.ok_node (by decide +kernel) t2039_ok t2049_ok
noncomputable def t2034 : Tree := .node t2025 10891829658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t2044
theorem t2034_ok : t2034.ok = true := Tree.ok_node (by decide +kernel) t2025_ok t2044_ok
noncomputable def t2015 : Tree := .node t1996 10886973046 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t2034
theorem t2015_ok : t2015.ok = true := Tree.ok_node (by decide +kernel) t1996_ok t2034_ok
noncomputable def t2054 : Tree := .node Tree.nil 10898511274 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t2054_ok : t2054.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2055 : Tree := .node t2054 10898511466 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 3 30) Tree.nil
theorem t2055_ok : t2055.ok = true := Tree.ok_node (by decide +kernel) t2054_ok rfl
noncomputable def t2057 : Tree := .node Tree.nil 10898512234 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 3 30) Tree.nil
theorem t2057_ok : t2057.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2056 : Tree := .node t2055 10898511514 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t2057
theorem t2056_ok : t2056.ok = true := Tree.ok_node (by decide +kernel) t2055_ok t2057_ok
noncomputable def t2059 : Tree := .node Tree.nil 10898970330 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.sloop 1 16) Tree.nil
theorem t2059_ok : t2059.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2060 : Tree := .node t2059 10898970458 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.sloop 1 16) Tree.nil
theorem t2060_ok : t2060.ok = true := Tree.ok_node (by decide +kernel) t2059_ok rfl
noncomputable def t2062 : Tree := .node Tree.nil 10905623066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t2062_ok : t2062.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2061 : Tree := .node t2060 10905610778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) t2062
theorem t2061_ok : t2061.ok = true := Tree.ok_node (by decide +kernel) t2060_ok t2062_ok
noncomputable def t2058 : Tree := .node t2056 10898512282 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 2 30) t2061
theorem t2058_ok : t2058.ok = true := Tree.ok_node (by decide +kernel) t2056_ok t2061_ok
noncomputable def t2064 : Tree := .node Tree.nil 10906200602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2)))))))) [] (.loop 30) Tree.nil
theorem t2064_ok : t2064.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2065 : Tree := .node t2064 10906540570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t2065_ok : t2065.ok = true := Tree.ok_node (by decide +kernel) t2064_ok rfl
noncomputable def t2067 : Tree := .node Tree.nil 10907773466 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2)))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2)))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2))))))))] [(1, 4)] 0) Tree.nil
theorem t2067_ok : t2067.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2066 : Tree := .node t2065 10906554522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.loop 30) t2067
theorem t2066_ok : t2066.ok = true := Tree.ok_node (by decide +kernel) t2065_ok t2067_ok
noncomputable def t2069 : Tree := .node Tree.nil 10908183066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t2069_ok : t2069.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2071 : Tree := .node Tree.nil 10908559898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) Tree.nil
theorem t2071_ok : t2071.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2070 : Tree := .node t2069 10908248602 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))))) [] (.loop 30) t2071
theorem t2070_ok : t2070.ok = true := Tree.ok_node (by decide +kernel) t2069_ok t2071_ok
noncomputable def t2068 : Tree := .node t2066 10908166682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0, 0, 0, 0] (.spine 4 30) t2070
theorem t2068_ok : t2068.ok = true := Tree.ok_node (by decide +kernel) t2066_ok t2070_ok
noncomputable def t2063 : Tree := .node t2058 10906167834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1)))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) t2068
theorem t2063_ok : t2063.ok = true := Tree.ok_node (by decide +kernel) t2058_ok t2068_ok
noncomputable def t2073 : Tree := .node Tree.nil 10908756506 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t2073_ok : t2073.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2074 : Tree := .node t2073 10908768794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t2074_ok : t2074.ok = true := Tree.ok_node (by decide +kernel) t2073_ok rfl
noncomputable def t2076 : Tree := .node Tree.nil 10908770666 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.sloop 1 16) Tree.nil
theorem t2076_ok : t2076.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2075 : Tree := .node t2074 10908770422 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [0, 0] (.sloop 1 16) t2076
theorem t2075_ok : t2075.ok = true := Tree.ok_node (by decide +kernel) t2074_ok t2076_ok
noncomputable def t2078 : Tree := .node Tree.nil 10908969498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))))) [0, 0, 0, 0, 0, 0] (.spine 4 30) Tree.nil
theorem t2078_ok : t2078.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2079 : Tree := .node t2078 10909018650 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t2079_ok : t2079.ok = true := Tree.ok_node (by decide +kernel) t2078_ok rfl
noncomputable def t2081 : Tree := .node Tree.nil 10909032566 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t2081_ok : t2081.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2080 : Tree := .node t2079 10909030938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) t2081
theorem t2080_ok : t2080.ok = true := Tree.ok_node (by decide +kernel) t2079_ok t2081_ok
noncomputable def t2077 : Tree := .node t2075 10908770714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t2080
theorem t2077_ok : t2077.ok = true := Tree.ok_node (by decide +kernel) t2075_ok t2080_ok
noncomputable def t2083 : Tree := .node Tree.nil 10909032858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2083_ok : t2083.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2084 : Tree := .node t2083 10911853082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2084_ok : t2084.ok = true := Tree.ok_node (by decide +kernel) t2083_ok rfl
noncomputable def t2086 : Tree := .node Tree.nil 10911914522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2086_ok : t2086.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2085 : Tree := .node t2084 10911902234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) t2086
theorem t2085_ok : t2085.ok = true := Tree.ok_node (by decide +kernel) t2084_ok t2086_ok
noncomputable def t2088 : Tree := .node Tree.nil 10911916394 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0, 0] (.spine 1 30) Tree.nil
theorem t2088_ok : t2088.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2090 : Tree := .node Tree.nil 10912074266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1))))), (2, (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t2090_ok : t2090.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2089 : Tree := .node t2088 10911916442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0] (.spine 1 30) t2090
theorem t2089_ok : t2089.ok = true := Tree.ok_node (by decide +kernel) t2088_ok t2090_ok
noncomputable def t2087 : Tree := .node t2085 10911916150 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0, 0] (.loop 30) t2089
theorem t2087_ok : t2087.ok = true := Tree.ok_node (by decide +kernel) t2085_ok t2089_ok
noncomputable def t2082 : Tree := .node t2077 10909032810 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0, 0] (.spine 2 30) t2087
theorem t2082_ok : t2082.ok = true := Tree.ok_node (by decide +kernel) t2077_ok t2087_ok
noncomputable def t2072 : Tree := .node t2063 10908576282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))))) [0, 0, 0] (.spine 1 30) t2082
theorem t2072_ok : t2072.ok = true := Tree.ok_node (by decide +kernel) t2063_ok t2082_ok
noncomputable def t2092 : Tree := .node Tree.nil 10912111130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t2092_ok : t2092.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2093 : Tree := .node t2092 10912112758 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t2093_ok : t2093.ok = true := Tree.ok_node (by decide +kernel) t2092_ok rfl
noncomputable def t2095 : Tree := .node Tree.nil 10912113050 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [0] (.spine 1 30) Tree.nil
theorem t2095_ok : t2095.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2094 : Tree := .node t2093 10912113002 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [0, 0] (.spine 2 30) t2095
theorem t2094_ok : t2094.ok = true := Tree.ok_node (by decide +kernel) t2093_ok t2095_ok
noncomputable def t2097 : Tree := .node Tree.nil 10912138714 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0, 0, 1] (.sloop 1 16) Tree.nil
theorem t2097_ok : t2097.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2098 : Tree := .node t2097 10912138870 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t2098_ok : t2098.ok = true := Tree.ok_node (by decide +kernel) t2097_ok rfl
noncomputable def t2100 : Tree := .node Tree.nil 10912141786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t2100_ok : t2100.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2099 : Tree := .node t2098 10912141466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t2100
theorem t2099_ok : t2099.ok = true := Tree.ok_node (by decide +kernel) t2098_ok t2100_ok
noncomputable def t2096 : Tree := .node t2094 10912137710 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t2099
theorem t2096_ok : t2096.ok = true := Tree.ok_node (by decide +kernel) t2094_ok t2099_ok
noncomputable def t2102 : Tree := .node Tree.nil 10912142954 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) Tree.nil
theorem t2102_ok : t2102.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2103 : Tree := .node t2102 10912143002 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t2103_ok : t2103.ok = true := Tree.ok_node (by decide +kernel) t2102_ok rfl
noncomputable def t2105 : Tree := .node Tree.nil 10912143770 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 2 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t2105_ok : t2105.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2104 : Tree := .node t2103 10912143722 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t2105
theorem t2104_ok : t2104.ok = true := Tree.ok_node (by decide +kernel) t2103_ok t2105_ok
noncomputable def t2107 : Tree := .node Tree.nil 10914540058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))))) [0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t2107_ok : t2107.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2109 : Tree := .node Tree.nil 10915310106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t2109_ok : t2109.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2108 : Tree := .node t2107 10915260954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))))) [] (.loop 30) t2109
theorem t2108_ok : t2108.ok = true := Tree.ok_node (by decide +kernel) t2107_ok t2109_ok
noncomputable def t2106 : Tree := .node t2104 10914474522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))))) [] (.sloop 1 16) t2108
theorem t2106_ok : t2106.ok = true := Tree.ok_node (by decide +kernel) t2104_ok t2108_ok
noncomputable def t2101 : Tree := .node t2096 10912142762 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.sloop 1 16) t2106
theorem t2101_ok : t2101.ok = true := Tree.ok_node (by decide +kernel) t2096_ok t2106_ok
noncomputable def t2111 : Tree := .node Tree.nil 10915324022 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 2)] 0) Tree.nil
theorem t2111_ok : t2111.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2112 : Tree := .node t2111 10915324266 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [] (.sloop 1 16) Tree.nil
theorem t2112_ok : t2112.ok = true := Tree.ok_node (by decide +kernel) t2111_ok rfl
noncomputable def t2114 : Tree := .node Tree.nil 10916112922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))))] [(1, 4)] 0) Tree.nil
theorem t2114_ok : t2114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2113 : Tree := .node t2112 10915324314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 2)] 0) t2114
theorem t2113_ok : t2113.ok = true := Tree.ok_node (by decide +kernel) t2112_ok t2114_ok
noncomputable def t2116 : Tree := .node Tree.nil 10918980122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t2116_ok : t2116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2117 : Tree := .node t2116 10919123482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.sloop 1 16) Tree.nil
theorem t2117_ok : t2117.ok = true := Tree.ok_node (by decide +kernel) t2116_ok rfl
noncomputable def t2119 : Tree := .node Tree.nil 10919151834 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t2119_ok : t2119.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2118 : Tree := .node t2117 10919137434 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t2119
theorem t2118_ok : t2118.ok = true := Tree.ok_node (by decide +kernel) t2117_ok t2119_ok
noncomputable def t2115 : Tree := .node t2113 10918406682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) t2118
theorem t2115_ok : t2115.ok = true := Tree.ok_node (by decide +kernel) t2113_ok t2118_ok
noncomputable def t2121 : Tree := .node Tree.nil 10919152026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t2121_ok : t2121.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2122 : Tree := .node t2121 10919152234 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t2122_ok : t2122.ok = true := Tree.ok_node (by decide +kernel) t2121_ok rfl
noncomputable def t2124 : Tree := .node Tree.nil 10924288538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))))) [] (.sloop 1 16) Tree.nil
theorem t2124_ok : t2124.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2123 : Tree := .node t2122 10919152794 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t2124
theorem t2123_ok : t2123.ok = true := Tree.ok_node (by decide +kernel) t2122_ok t2124_ok
noncomputable def t2126 : Tree := .node Tree.nil 10924485146 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2126_ok : t2126.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2128 : Tree := .node Tree.nil 10924499062 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t2128_ok : t2128.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2127 : Tree := .node t2126 10924497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) t2128
theorem t2127_ok : t2127.ok = true := Tree.ok_node (by decide +kernel) t2126_ok t2128_ok
noncomputable def t2125 : Tree := .node t2123 10924304922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))))) [0, 0, 0] (.spine 2 30) t2127
theorem t2125_ok : t2125.ok = true := Tree.ok_node (by decide +kernel) t2123_ok t2127_ok
noncomputable def t2120 : Tree := .node t2115 10919151850 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0, 0, 0] (.spine 2 30) t2125
theorem t2120_ok : t2120.ok = true := Tree.ok_node (by decide +kernel) t2115_ok t2125_ok
noncomputable def t2110 : Tree := .node t2101 10915322394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) t2120
theorem t2110_ok : t2110.ok = true := Tree.ok_node (by decide +kernel) t2101_ok t2120_ok
noncomputable def t2091 : Tree := .node t2072 10912098842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) t2110
theorem t2091_ok : t2091.ok = true := Tree.ok_node (by decide +kernel) t2072_ok t2110_ok
noncomputable def t2053 : Tree := .node t2015 10898510298 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 1 30) t2091
theorem t2053_ok : t2053.ok = true := Tree.ok_node (by decide +kernel) t2015_ok t2091_ok
noncomputable def t1977 : Tree := .node t1901 10885175834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) t2053
theorem t1977_ok : t1977.ok = true := Tree.ok_node (by decide +kernel) t1901_ok t2053_ok
noncomputable def t2130 : Tree := .node Tree.nil 10924499354 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2130_ok : t2130.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2131 : Tree := .node t2130 10924698138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t2131_ok : t2131.ok = true := Tree.ok_node (by decide +kernel) t2130_ok rfl
noncomputable def t2133 : Tree := .node Tree.nil 10925414938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t2133_ok : t2133.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2132 : Tree := .node t2131 10925271578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))))) [] (.loop 30) t2133
theorem t2132_ok : t2132.ok = true := Tree.ok_node (by decide +kernel) t2131_ok t2133_ok
noncomputable def t2135 : Tree := .node Tree.nil 10925443290 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2135_ok : t2135.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2136 : Tree := .node t2135 10925443306 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2136_ok : t2136.ok = true := Tree.ok_node (by decide +kernel) t2135_ok rfl
noncomputable def t2138 : Tree := .node Tree.nil 10925443690 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2138_ok : t2138.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2137 : Tree := .node t2136 10925443482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.spine 1 30) t2138
theorem t2137_ok : t2137.ok = true := Tree.ok_node (by decide +kernel) t2136_ok t2138_ok
noncomputable def t2134 : Tree := .node t2132 10925428890 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t2137
theorem t2134_ok : t2134.ok = true := Tree.ok_node (by decide +kernel) t2132_ok t2137_ok
noncomputable def t2140 : Tree := .node Tree.nil 10926706842 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2140_ok : t2140.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2141 : Tree := .node t2140 10926742042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.app (.var 0) (.var 0))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t2141_ok : t2141.ok = true := Tree.ok_node (by decide +kernel) t2140_ok rfl
noncomputable def t2143 : Tree := .node Tree.nil 10926791194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2143_ok : t2143.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2142 : Tree := .node t2141 10926746138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t2143
theorem t2142_ok : t2142.ok = true := Tree.ok_node (by decide +kernel) t2141_ok t2143_ok
noncomputable def t2145 : Tree := .node Tree.nil 10926793066 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] .open7 Tree.nil
theorem t2145_ok : t2145.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2147 : Tree := .node Tree.nil 10926844442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t2147_ok : t2147.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2146 : Tree := .node t2145 10926793114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] .open8 t2147
theorem t2146_ok : t2146.ok = true := Tree.ok_node (by decide +kernel) t2145_ok t2147_ok
noncomputable def t2144 : Tree := .node t2142 10926792822 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0, 0] (.sloop 1 16) t2146
theorem t2144_ok : t2144.ok = true := Tree.ok_node (by decide +kernel) t2142_ok t2146_ok
noncomputable def t2139 : Tree := .node t2134 10925444250 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t2144
theorem t2139_ok : t2139.ok = true := Tree.ok_node (by decide +kernel) t2134_ok t2144_ok
noncomputable def t2149 : Tree := .node Tree.nil 10926987802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t2149_ok : t2149.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2150 : Tree := .node t2149 10927001754 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2150_ok : t2150.ok = true := Tree.ok_node (by decide +kernel) t2149_ok rfl
noncomputable def t2152 : Tree := .node Tree.nil 10927016154 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2152_ok : t2152.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2151 : Tree := .node t2150 10927014518 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t2152
theorem t2151_ok : t2151.ok = true := Tree.ok_node (by decide +kernel) t2150_ok t2152_ok
noncomputable def t2154 : Tree := .node Tree.nil 10927016346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2154_ok : t2154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2155 : Tree := .node t2154 10927016554 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t2155_ok : t2155.ok = true := Tree.ok_node (by decide +kernel) t2154_ok rfl
noncomputable def t2157 : Tree := .node Tree.nil 10927219574 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t2157_ok : t2157.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2156 : Tree := .node t2155 10927017114 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t2157
theorem t2156_ok : t2156.ok = true := Tree.ok_node (by decide +kernel) t2155_ok t2157_ok
noncomputable def t2153 : Tree := .node t2151 10927016170 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t2156
theorem t2153_ok : t2153.ok = true := Tree.ok_node (by decide +kernel) t2151_ok t2156_ok
noncomputable def t2159 : Tree := .node Tree.nil 10927220342 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t2159_ok : t2159.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2160 : Tree := .node t2159 10927243674 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2160_ok : t2160.ok = true := Tree.ok_node (by decide +kernel) t2159_ok rfl
noncomputable def t2162 : Tree := .node Tree.nil 10927244250 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t2162_ok : t2162.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2161 : Tree := .node t2160 10927244218 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t2162
theorem t2161_ok : t2161.ok = true := Tree.ok_node (by decide +kernel) t2160_ok t2162_ok
noncomputable def t2164 : Tree := .node Tree.nil 10927246186 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2164_ok : t2164.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2166 : Tree := .node Tree.nil 10927246554 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2166_ok : t2166.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2165 : Tree := .node t2164 10927246250 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0, 0] (.spine 2 30) t2166
theorem t2165_ok : t2165.ok = true := Tree.ok_node (by decide +kernel) t2164_ok t2166_ok
noncomputable def t2163 : Tree := .node t2161 10927246170 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.spine 2 30) t2165
theorem t2163_ok : t2163.ok = true := Tree.ok_node (by decide +kernel) t2161_ok t2165_ok
noncomputable def t2158 : Tree := .node t2153 10927219670 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.spine 1 30) t2163
theorem t2158_ok : t2158.ok = true := Tree.ok_node (by decide +kernel) t2153_ok t2163_ok
noncomputable def t2148 : Tree := .node t2139 10926903450 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t2158
theorem t2148_ok : t2148.ok = true := Tree.ok_node (by decide +kernel) t2139_ok t2158_ok
noncomputable def t2168 : Tree := .node Tree.nil 10927246746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2168_ok : t2168.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2169 : Tree := .node t2168 10927246954 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2169_ok : t2169.ok = true := Tree.ok_node (by decide +kernel) t2168_ok rfl
noncomputable def t2171 : Tree := .node Tree.nil 10927249770 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2171_ok : t2171.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2170 : Tree := .node t2169 10927247002 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t2171
theorem t2170_ok : t2170.ok = true := Tree.ok_node (by decide +kernel) t2169_ok t2171_ok
noncomputable def t2173 : Tree := .node Tree.nil 10927252330 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t2173_ok : t2173.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2174 : Tree := .node t2173 10927252394 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0] (.spine 2 30) Tree.nil
theorem t2174_ok : t2174.ok = true := Tree.ok_node (by decide +kernel) t2173_ok rfl
noncomputable def t2176 : Tree := .node Tree.nil 10927253146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2176_ok : t2176.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2175 : Tree := .node t2174 10927253098 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) t2176
theorem t2175_ok : t2175.ok = true := Tree.ok_node (by decide +kernel) t2174_ok t2176_ok
noncomputable def t2172 : Tree := .node t2170 10927249818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t2175
theorem t2172_ok : t2172.ok = true := Tree.ok_node (by decide +kernel) t2170_ok t2175_ok
noncomputable def t2178 : Tree := .node Tree.nil 10927256170 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t2178_ok : t2178.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2179 : Tree := .node t2178 10927256730 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2179_ok : t2179.ok = true := Tree.ok_node (by decide +kernel) t2178_ok rfl
noncomputable def t2181 : Tree := .node Tree.nil 10927261930 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2181_ok : t2181.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2180 : Tree := .node t2179 10927261914 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t2181
theorem t2180_ok : t2180.ok = true := Tree.ok_node (by decide +kernel) t2179_ok t2181_ok
noncomputable def t2183 : Tree := .node Tree.nil 10927262314 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t2183_ok : t2183.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2185 : Tree := .node Tree.nil 10947154074 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.lam (.var 0)))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2185_ok : t2185.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2184 : Tree := .node t2183 10927262874 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t2185
theorem t2184_ok : t2184.ok = true := Tree.ok_node (by decide +kernel) t2183_ok t2185_ok
noncomputable def t2182 : Tree := .node t2180 10927262106 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t2184
theorem t2182_ok : t2182.ok = true := Tree.ok_node (by decide +kernel) t2180_ok t2184_ok
noncomputable def t2177 : Tree := .node t2172 10927253930 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t2182
theorem t2177_ok : t2177.ok = true := Tree.ok_node (by decide +kernel) t2172_ok t2182_ok
noncomputable def t2187 : Tree := .node Tree.nil 10947252378 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 2))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2187_ok : t2187.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2188 : Tree := .node t2187 10947291674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.lam (.var 1)))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2188_ok : t2188.ok = true := Tree.ok_node (by decide +kernel) t2187_ok rfl
noncomputable def t2190 : Tree := .node Tree.nil 10947377690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))) (.var 0)))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t2190_ok : t2190.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2189 : Tree := .node t2188 10947350682 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) t2190
theorem t2189_ok : t2189.ok = true := Tree.ok_node (by decide +kernel) t2188_ok t2190_ok
noncomputable def t2192 : Tree := .node Tree.nil 10947435034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2192_ok : t2192.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2193 : Tree := .node t2192 10947461750 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2193_ok : t2193.ok = true := Tree.ok_node (by decide +kernel) t2192_ok rfl
noncomputable def t2195 : Tree := .node Tree.nil 10947464346 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2195_ok : t2195.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2194 : Tree := .node t2193 10947463786 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t2195
theorem t2194_ok : t2194.ok = true := Tree.ok_node (by decide +kernel) t2193_ok t2195_ok
noncomputable def t2191 : Tree := .node t2189 10947385882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))) (.var 0)))) [] (.loop 30) t2194
theorem t2191_ok : t2191.ok = true := Tree.ok_node (by decide +kernel) t2189_ok t2194_ok
noncomputable def t2197 : Tree := .node Tree.nil 10947779098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2197_ok : t2197.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2198 : Tree := .node t2197 10947877402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)))) [0, 0, 0, 0, 0] (.spine 4 30) Tree.nil
theorem t2198_ok : t2198.ok = true := Tree.ok_node (by decide +kernel) t2197_ok rfl
noncomputable def t2200 : Tree := .node Tree.nil 10947897882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2200_ok : t2200.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2199 : Tree := .node t2198 10947881498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) t2200
theorem t2199_ok : t2199.ok = true := Tree.ok_node (by decide +kernel) t2198_ok t2200_ok
noncomputable def t2202 : Tree := .node Tree.nil 10947979802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2202_ok : t2202.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2204 : Tree := .node Tree.nil 10948026486 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t2204_ok : t2204.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2203 : Tree := .node t2202 10948024858 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.loop 30) t2204
theorem t2203_ok : t2203.ok = true := Tree.ok_node (by decide +kernel) t2202_ok t2204_ok
noncomputable def t2201 : Tree := .node t2199 10947975706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))) (.var 0)))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t2203
theorem t2201_ok : t2201.ok = true := Tree.ok_node (by decide +kernel) t2199_ok t2203_ok
noncomputable def t2196 : Tree := .node t2191 10947743898 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 0))))) (.var 0)))) [] (.loop 30) t2201
theorem t2196_ok : t2196.ok = true := Tree.ok_node (by decide +kernel) t2191_ok t2201_ok
noncomputable def t2186 : Tree := .node t2177 10947238426 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))) (.var 0)))) [] (.loop 30) t2196
theorem t2186_ok : t2186.ok = true := Tree.ok_node (by decide +kernel) t2177_ok t2196_ok
noncomputable def t2167 : Tree := .node t2148 10927246570 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0, 0, 0] (.spine 4 30) t2186
theorem t2167_ok : t2167.ok = true := Tree.ok_node (by decide +kernel) t2148_ok t2186_ok
noncomputable def t2206 : Tree := .node Tree.nil 10948026778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t2206_ok : t2206.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2207 : Tree := .node t2206 10948078106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)))) [0, 0, 0, 0] (.spine 3 30) Tree.nil
theorem t2207_ok : t2207.ok = true := Tree.ok_node (by decide +kernel) t2206_ok rfl
noncomputable def t2209 : Tree := .node Tree.nil 10948092022 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t2209_ok : t2209.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2208 : Tree := .node t2207 10948090394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [] (.loop 30) t2209
theorem t2208_ok : t2208.ok = true := Tree.ok_node (by decide +kernel) t2207_ok t2209_ok
noncomputable def t2211 : Tree := .node Tree.nil 10948092314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t2211_ok : t2211.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2212 : Tree := .node t2211 10948104346 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2212_ok : t2212.ok = true := Tree.ok_node (by decide +kernel) t2211_ok rfl
noncomputable def t2214 : Tree := .node Tree.nil 10948799002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2214_ok : t2214.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2213 : Tree := .node t2212 10948453530 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t2214
theorem t2213_ok : t2213.ok = true := Tree.ok_node (by decide +kernel) t2212_ok t2214_ok
noncomputable def t2210 : Tree := .node t2208 10948092266 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0, 0] (.spine 3 30) t2213
theorem t2210_ok : t2210.ok = true := Tree.ok_node (by decide +kernel) t2208_ok t2213_ok
noncomputable def t2216 : Tree := .node Tree.nil 10948812918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t2216_ok : t2216.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2217 : Tree := .node t2216 10948813162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t2217_ok : t2217.ok = true := Tree.ok_node (by decide +kernel) t2216_ok rfl
noncomputable def t2219 : Tree := .node Tree.nil 10948837870 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2219_ok : t2219.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2218 : Tree := .node t2217 10948813210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [0] (.spine 1 30) t2219
theorem t2218_ok : t2218.ok = true := Tree.ok_node (by decide +kernel) t2217_ok t2219_ok
noncomputable def t2221 : Tree := .node Tree.nil 10948839030 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2221_ok : t2221.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2223 : Tree := .node Tree.nil 10948841946 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2223_ok : t2223.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2222 : Tree := .node t2221 10948841626 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t2223
theorem t2222_ok : t2222.ok = true := Tree.ok_node (by decide +kernel) t2221_ok t2223_ok
noncomputable def t2220 : Tree := .node t2218 10948838874 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [0, 0, 1] (.loop 30) t2222
theorem t2220_ok : t2220.ok = true := Tree.ok_node (by decide +kernel) t2218_ok t2222_ok
noncomputable def t2215 : Tree := .node t2210 10948811290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t2220
theorem t2215_ok : t2215.ok = true := Tree.ok_node (by decide +kernel) t2210_ok t2220_ok
noncomputable def t2225 : Tree := .node Tree.nil 10948843114 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2225_ok : t2225.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2226 : Tree := .node t2225 10948843162 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2226_ok : t2226.ok = true := Tree.ok_node (by decide +kernel) t2225_ok rfl
noncomputable def t2228 : Tree := .node Tree.nil 10948843930 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2228_ok : t2228.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2227 : Tree := .node t2226 10948843882 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t2228
theorem t2227_ok : t2227.ok = true := Tree.ok_node (by decide +kernel) t2226_ok t2228_ok
noncomputable def t2230 : Tree := .node Tree.nil 10949454362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.var 0)))) [] (.sloop 1 16) Tree.nil
theorem t2230_ok : t2230.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2231 : Tree := .node t2230 10949470746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.var 0)))) [0, 0, 0] (.spine 3 30) Tree.nil
theorem t2231_ok : t2231.ok = true := Tree.ok_node (by decide +kernel) t2230_ok rfl
noncomputable def t2233 : Tree := .node Tree.nil 10949663258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2233_ok : t2233.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2232 : Tree := .node t2231 10949650970 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t2233
theorem t2232_ok : t2232.ok = true := Tree.ok_node (by decide +kernel) t2231_ok t2233_ok
noncomputable def t2229 : Tree := .node t2227 10949316762 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) t2232
theorem t2229_ok : t2229.ok = true := Tree.ok_node (by decide +kernel) t2227_ok t2232_ok
noncomputable def t2235 : Tree := .node Tree.nil 10949665130 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2235_ok : t2235.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2236 : Tree := .node t2235 10949665178 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2236_ok : t2236.ok = true := Tree.ok_node (by decide +kernel) t2235_ok rfl
noncomputable def t2238 : Tree := .node Tree.nil 10950103194 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2238_ok : t2238.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2237 : Tree := .node t2236 10949863962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.var 0)))) [] (.loop 30) t2238
theorem t2237_ok : t2237.ok = true := Tree.ok_node (by decide +kernel) t2236_ok t2238_ok
noncomputable def t2240 : Tree := .node Tree.nil 10950496410 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2240_ok : t2240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2242 : Tree := .node Tree.nil 10950594714 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2242_ok : t2242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2241 : Tree := .node t2240 10950580762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))) (.var 0))))] [(1, 4)] 0) t2242
theorem t2241_ok : t2241.ok = true := Tree.ok_node (by decide +kernel) t2240_ok t2242_ok
noncomputable def t2239 : Tree := .node t2237 10950437402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.var 0)))) [] (.loop 30) t2241
theorem t2239_ok : t2239.ok = true := Tree.ok_node (by decide +kernel) t2237_ok t2241_ok
noncomputable def t2234 : Tree := .node t2229 10949664886 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t2239
theorem t2234_ok : t2234.ok = true := Tree.ok_node (by decide +kernel) t2229_ok t2239_ok
noncomputable def t2224 : Tree := .node t2215 10948842922 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t2234
theorem t2224_ok : t2224.ok = true := Tree.ok_node (by decide +kernel) t2215_ok t2234_ok
noncomputable def t2244 : Tree := .node Tree.nil 10950609114 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2244_ok : t2244.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2245 : Tree := .node t2244 10950609130 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2245_ok : t2245.ok = true := Tree.ok_node (by decide +kernel) t2244_ok rfl
noncomputable def t2247 : Tree := .node Tree.nil 10950609514 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2247_ok : t2247.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2246 : Tree := .node t2245 10950609306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) t2247
theorem t2246_ok : t2246.ok = true := Tree.ok_node (by decide +kernel) t2245_ok t2247_ok
noncomputable def t2249 : Tree := .node Tree.nil 10951872666 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2249_ok : t2249.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2250 : Tree := .node t2249 10951907866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t2250_ok : t2250.ok = true := Tree.ok_node (by decide +kernel) t2249_ok rfl
noncomputable def t2252 : Tree := .node Tree.nil 10951957018 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2252_ok : t2252.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2251 : Tree := .node t2250 10951911962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t2252
theorem t2251_ok : t2251.ok = true := Tree.ok_node (by decide +kernel) t2250_ok t2252_ok
noncomputable def t2248 : Tree := .node t2246 10950610074 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t2251
theorem t2248_ok : t2248.ok = true := Tree.ok_node (by decide +kernel) t2246_ok t2251_ok
noncomputable def t2254 : Tree := .node Tree.nil 10951958890 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 5 30) Tree.nil
theorem t2254_ok : t2254.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2255 : Tree := .node t2254 10951958938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t2255_ok : t2255.ok = true := Tree.ok_node (by decide +kernel) t2254_ok rfl
noncomputable def t2257 : Tree := .node Tree.nil 10952069274 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2257_ok : t2257.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2256 : Tree := .node t2255 10952010266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 5 30) t2257
theorem t2256_ok : t2256.ok = true := Tree.ok_node (by decide +kernel) t2255_ok t2257_ok
noncomputable def t2259 : Tree := .node Tree.nil 10952167578 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2259_ok : t2259.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2261 : Tree := .node Tree.nil 10952181978 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2261_ok : t2261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2260 : Tree := .node t2259 10952180342 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t2261
theorem t2260_ok : t2260.ok = true := Tree.ok_node (by decide +kernel) t2259_ok t2261_ok
noncomputable def t2258 : Tree := .node t2256 10952153626 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t2260
theorem t2258_ok : t2258.ok = true := Tree.ok_node (by decide +kernel) t2256_ok t2260_ok
noncomputable def t2253 : Tree := .node t2248 10951958646 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 2 30) t2258
theorem t2253_ok : t2253.ok = true := Tree.ok_node (by decide +kernel) t2248_ok t2258_ok
noncomputable def t2263 : Tree := .node Tree.nil 10952182170 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2263_ok : t2263.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2264 : Tree := .node t2263 10952182378 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t2264_ok : t2264.ok = true := Tree.ok_node (by decide +kernel) t2263_ok rfl
noncomputable def t2266 : Tree := .node Tree.nil 10952385398 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t2266_ok : t2266.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2265 : Tree := .node t2264 10952182938 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0] (.spine 1 30) t2266
theorem t2265_ok : t2265.ok = true := Tree.ok_node (by decide +kernel) t2264_ok t2266_ok
noncomputable def t2268 : Tree := .node Tree.nil 10952386166 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) Tree.nil
theorem t2268_ok : t2268.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2269 : Tree := .node t2268 10952387034 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t2269_ok : t2269.ok = true := Tree.ok_node (by decide +kernel) t2268_ok rfl
noncomputable def t2271 : Tree := .node Tree.nil 10952409498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2271_ok : t2271.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2270 : Tree := .node t2269 10952389238 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2271
theorem t2270_ok : t2270.ok = true := Tree.ok_node (by decide +kernel) t2269_ok t2271_ok
noncomputable def t2267 : Tree := .node t2265 10952385494 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 1 30) t2270
theorem t2267_ok : t2267.ok = true := Tree.ok_node (by decide +kernel) t2265_ok t2270_ok
noncomputable def t2273 : Tree := .node Tree.nil 10952410074 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t2273_ok : t2273.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2274 : Tree := .node t2273 10952410266 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2274_ok : t2274.ok = true := Tree.ok_node (by decide +kernel) t2273_ok rfl
noncomputable def t2276 : Tree := .node Tree.nil 10952411994 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2276_ok : t2276.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2275 : Tree := .node t2274 10952411610 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2276
theorem t2275_ok : t2275.ok = true := Tree.ok_node (by decide +kernel) t2274_ok t2276_ok
noncomputable def t2278 : Tree := .node Tree.nil 10952412074 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0, 0, 0, 0] (.spine 4 30) Tree.nil
theorem t2278_ok : t2278.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2280 : Tree := .node Tree.nil 10952412394 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t2280_ok : t2280.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2279 : Tree := .node t2278 10952412378 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2280
theorem t2279_ok : t2279.ok = true := Tree.ok_node (by decide +kernel) t2278_ok t2280_ok
noncomputable def t2277 : Tree := .node t2275 10952412010 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2279
theorem t2277_ok : t2277.ok = true := Tree.ok_node (by decide +kernel) t2275_ok t2279_ok
noncomputable def t2272 : Tree := .node t2267 10952410042 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2277
theorem t2272_ok : t2272.ok = true := Tree.ok_node (by decide +kernel) t2267_ok t2277_ok
noncomputable def t2262 : Tree := .node t2253 10952181994 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t2272
theorem t2262_ok : t2262.ok = true := Tree.ok_node (by decide +kernel) t2253_ok t2272_ok
noncomputable def t2243 : Tree := .node t2224 10950607478 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t2262
theorem t2243_ok : t2243.ok = true := Tree.ok_node (by decide +kernel) t2224_ok t2262_ok
noncomputable def t2205 : Tree := .node t2167 10948026730 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t2243
theorem t2205_ok : t2205.ok = true := Tree.ok_node (by decide +kernel) t2167_ok t2243_ok
noncomputable def t2282 : Tree := .node Tree.nil 10952412778 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2282_ok : t2282.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2283 : Tree := .node t2282 10952412826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2283_ok : t2283.ok = true := Tree.ok_node (by decide +kernel) t2282_ok rfl
noncomputable def t2285 : Tree := .node Tree.nil 10952415642 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2285_ok : t2285.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2284 : Tree := .node t2283 10952415594 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) t2285
theorem t2284_ok : t2284.ok = true := Tree.ok_node (by decide +kernel) t2283_ok t2285_ok
noncomputable def t2287 : Tree := .node Tree.nil 10952418218 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 3 30) Tree.nil
theorem t2287_ok : t2287.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2288 : Tree := .node t2287 10952418922 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t2288_ok : t2288.ok = true := Tree.ok_node (by decide +kernel) t2287_ok rfl
noncomputable def t2290 : Tree := .node Tree.nil 10952419754 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2290_ok : t2290.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2289 : Tree := .node t2288 10952418970 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t2290
theorem t2289_ok : t2289.ok = true := Tree.ok_node (by decide +kernel) t2288_ok t2290_ok
noncomputable def t2286 : Tree := .node t2284 10952418154 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t2289
theorem t2286_ok : t2286.ok = true := Tree.ok_node (by decide +kernel) t2284_ok t2289_ok
noncomputable def t2292 : Tree := .node Tree.nil 10952422554 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2292_ok : t2292.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2293 : Tree := .node t2292 10952427738 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2293_ok : t2293.ok = true := Tree.ok_node (by decide +kernel) t2292_ok rfl
noncomputable def t2295 : Tree := .node Tree.nil 10952427930 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 2 30) Tree.nil
theorem t2295_ok : t2295.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2294 : Tree := .node t2293 10952427754 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t2295
theorem t2294_ok : t2294.ok = true := Tree.ok_node (by decide +kernel) t2293_ok t2295_ok
noncomputable def t2297 : Tree := .node Tree.nil 10952428698 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2297_ok : t2297.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2299 : Tree := .node Tree.nil 10955672502 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2299_ok : t2299.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2298 : Tree := .node t2297 10955660918 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 3)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2299
theorem t2298_ok : t2298.ok = true := Tree.ok_node (by decide +kernel) t2297_ok t2299_ok
noncomputable def t2296 : Tree := .node t2294 10952428138 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2298
theorem t2296_ok : t2296.ok = true := Tree.ok_node (by decide +kernel) t2294_ok t2298_ok
noncomputable def t2291 : Tree := .node t2286 10952421994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t2296
theorem t2291_ok : t2291.ok = true := Tree.ok_node (by decide +kernel) t2286_ok t2296_ok
noncomputable def t2301 : Tree := .node Tree.nil 10955690934 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2301_ok : t2301.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2302 : Tree := .node t2301 10955691638 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2302_ok : t2302.ok = true := Tree.ok_node (by decide +kernel) t2301_ok rfl
noncomputable def t2304 : Tree := .node Tree.nil 10955713686 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 0))) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2304_ok : t2304.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2303 : Tree := .node t2302 10955711670 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.lam (.var 0))) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2304
theorem t2303_ok : t2303.ok = true := Tree.ok_node (by decide +kernel) t2302_ok t2304_ok
noncomputable def t2306 : Tree := .node Tree.nil 10955758742 (.app (.lam (.lam (.app (.app (.app (.var 1) (.lam (.var 0))) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2306_ok : t2306.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2307 : Tree := .node t2306 10956046746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.lam (.var 1)))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2307_ok : t2307.ok = true := Tree.ok_node (by decide +kernel) t2306_ok rfl
noncomputable def t2309 : Tree := .node Tree.nil 10956049818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 1) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2309_ok : t2309.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2308 : Tree := .node t2307 10956048282 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 3))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2309
theorem t2308_ok : t2308.ok = true := Tree.ok_node (by decide +kernel) t2307_ok t2309_ok
noncomputable def t2305 : Tree := .node t2303 10955756150 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.lam (.var 0))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2308
theorem t2305_ok : t2305.ok = true := Tree.ok_node (by decide +kernel) t2303_ok t2308_ok
noncomputable def t2311 : Tree := .node Tree.nil 10956052842 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2311_ok : t2311.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2312 : Tree := .node t2311 10956052890 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2312_ok : t2312.ok = true := Tree.ok_node (by decide +kernel) t2311_ok rfl
noncomputable def t2314 : Tree := .node Tree.nil 10956056218 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2314_ok : t2314.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2313 : Tree := .node t2312 10956055962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2314
theorem t2313_ok : t2313.ok = true := Tree.ok_node (by decide +kernel) t2312_ok t2314_ok
noncomputable def t2316 : Tree := .node Tree.nil 10956062106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2316_ok : t2316.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2318 : Tree := .node Tree.nil 10956065386 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2318_ok : t2318.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2317 : Tree := .node t2316 10956065178 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2318
theorem t2317_ok : t2317.ok = true := Tree.ok_node (by decide +kernel) t2316_ok t2318_ok
noncomputable def t2315 : Tree := .node t2313 10956061594 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 2) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2317
theorem t2315_ok : t2315.ok = true := Tree.ok_node (by decide +kernel) t2313_ok t2317_ok
noncomputable def t2310 : Tree := .node t2305 10956050074 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.app (.var 0) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2315
theorem t2310_ok : t2310.ok = true := Tree.ok_node (by decide +kernel) t2305_ok t2315_ok
noncomputable def t2300 : Tree := .node t2291 10955673206 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2310
theorem t2300_ok : t2300.ok = true := Tree.ok_node (by decide +kernel) t2291_ok t2310_ok
noncomputable def t2320 : Tree := .node Tree.nil 10956072090 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2320_ok : t2320.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2321 : Tree := .node t2320 10956080538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2321_ok : t2321.ok = true := Tree.ok_node (by decide +kernel) t2320_ok rfl
noncomputable def t2323 : Tree := .node Tree.nil 10956082650 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2323_ok : t2323.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2322 : Tree := .node t2321 10956080794 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2323
theorem t2322_ok : t2322.ok = true := Tree.ok_node (by decide +kernel) t2321_ok t2323_ok
noncomputable def t2325 : Tree := .node Tree.nil 10956085722 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2325_ok : t2325.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2326 : Tree := .node t2325 10956086490 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2326_ok : t2326.ok = true := Tree.ok_node (by decide +kernel) t2325_ok rfl
noncomputable def t2328 : Tree := .node Tree.nil 10956086682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2328_ok : t2328.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2327 : Tree := .node t2326 10956086506 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2328
theorem t2327_ok : t2327.ok = true := Tree.ok_node (by decide +kernel) t2326_ok t2328_ok
noncomputable def t2324 : Tree := .node t2322 10956083034 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2327
theorem t2324_ok : t2324.ok = true := Tree.ok_node (by decide +kernel) t2322_ok t2327_ok
noncomputable def t2330 : Tree := .node Tree.nil 10956089178 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2330_ok : t2330.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2331 : Tree := .node t2330 10956089194 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2331_ok : t2331.ok = true := Tree.ok_node (by decide +kernel) t2330_ok rfl
noncomputable def t2333 : Tree := .node Tree.nil 10956093082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2333_ok : t2333.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2332 : Tree := .node t2331 10956092826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2333
theorem t2332_ok : t2332.ok = true := Tree.ok_node (by decide +kernel) t2331_ok t2333_ok
noncomputable def t2335 : Tree := .node Tree.nil 10956098010 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2335_ok : t2335.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2337 : Tree := .node Tree.nil 10956099226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2337_ok : t2337.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2336 : Tree := .node t2335 10956098970 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2337
theorem t2336_ok : t2336.ok = true := Tree.ok_node (by decide +kernel) t2335_ok t2337_ok
noncomputable def t2334 : Tree := .node t2332 10956094106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2336
theorem t2334_ok : t2334.ok = true := Tree.ok_node (by decide +kernel) t2332_ok t2336_ok
noncomputable def t2329 : Tree := .node t2324 10956089050 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.sloop 1 16) t2334
theorem t2329_ok : t2329.ok = true := Tree.ok_node (by decide +kernel) t2324_ok t2334_ok
noncomputable def t2339 : Tree := .node Tree.nil 10956102042 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2339_ok : t2339.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2340 : Tree := .node t2339 10956104922 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.lam (.var 1))) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2340_ok : t2340.ok = true := Tree.ok_node (by decide +kernel) t2339_ok rfl
noncomputable def t2342 : Tree := .node Tree.nil 10956105370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2342_ok : t2342.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2341 : Tree := .node t2340 10956104938 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2342
theorem t2341_ok : t2341.ok = true := Tree.ok_node (by decide +kernel) t2340_ok t2342_ok
noncomputable def t2344 : Tree := .node Tree.nil 10956106138 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2344_ok : t2344.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2345 : Tree := .node t2344 10956106906 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2345_ok : t2345.ok = true := Tree.ok_node (by decide +kernel) t2344_ok rfl
noncomputable def t2347 : Tree := .node Tree.nil 10956148890 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2347_ok : t2347.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2346 : Tree := .node t2345 10956120474 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2347
theorem t2346_ok : t2346.ok = true := Tree.ok_node (by decide +kernel) t2345_ok t2347_ok
noncomputable def t2343 : Tree := .node t2341 10956106090 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2346
theorem t2343_ok : t2343.ok = true := Tree.ok_node (by decide +kernel) t2341_ok t2346_ok
noncomputable def t2349 : Tree := .node Tree.nil 10956150186 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2349_ok : t2349.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2350 : Tree := .node t2349 10956150378 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2350_ok : t2350.ok = true := Tree.ok_node (by decide +kernel) t2349_ok rfl
noncomputable def t2352 : Tree := .node Tree.nil 10956151146 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2352_ok : t2352.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2351 : Tree := .node t2350 10956150426 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2352
theorem t2351_ok : t2351.ok = true := Tree.ok_node (by decide +kernel) t2350_ok t2352_ok
noncomputable def t2354 : Tree := .node Tree.nil 10956179050 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2354_ok : t2354.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2356 : Tree := .node Tree.nil 10956181226 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2356_ok : t2356.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2355 : Tree := .node t2354 10956179098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2356
theorem t2355_ok : t2355.ok = true := Tree.ok_node (by decide +kernel) t2354_ok t2356_ok
noncomputable def t2353 : Tree := .node t2351 10956151194 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2355
theorem t2353_ok : t2353.ok = true := Tree.ok_node (by decide +kernel) t2351_ok t2355_ok
noncomputable def t2348 : Tree := .node t2343 10956149210 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2353
theorem t2348_ok : t2348.ok = true := Tree.ok_node (by decide +kernel) t2343_ok t2353_ok
noncomputable def t2338 : Tree := .node t2329 10956101994 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2348
theorem t2338_ok : t2338.ok = true := Tree.ok_node (by decide +kernel) t2329_ok t2348_ok
noncomputable def t2319 : Tree := .node t2300 10956065946 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2338
theorem t2319_ok : t2319.ok = true := Tree.ok_node (by decide +kernel) t2300_ok t2338_ok
noncomputable def t2358 : Tree := .node Tree.nil 10956187498 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2358_ok : t2358.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2359 : Tree := .node t2358 10956189034 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2359_ok : t2359.ok = true := Tree.ok_node (by decide +kernel) t2358_ok rfl
noncomputable def t2361 : Tree := .node Tree.nil 10956189354 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2361_ok : t2361.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2360 : Tree := .node t2359 10956189098 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) t2361
theorem t2360_ok : t2360.ok = true := Tree.ok_node (by decide +kernel) t2359_ok t2361_ok
noncomputable def t2363 : Tree := .node Tree.nil 10956190634 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2363_ok : t2363.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2364 : Tree := .node t2363 10956191338 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2364_ok : t2364.ok = true := Tree.ok_node (by decide +kernel) t2363_ok rfl
noncomputable def t2366 : Tree := .node Tree.nil 10956192170 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t2366_ok : t2366.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2365 : Tree := .node t2364 10956191386 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2366
theorem t2365_ok : t2365.ok = true := Tree.ok_node (by decide +kernel) t2364_ok t2366_ok
noncomputable def t2362 : Tree := .node t2360 10956190570 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0] (.spine 1 30) t2365
theorem t2362_ok : t2362.ok = true := Tree.ok_node (by decide +kernel) t2360_ok t2365_ok
noncomputable def t2368 : Tree := .node Tree.nil 10956192410 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2368_ok : t2368.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2369 : Tree := .node t2368 10956203434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2369_ok : t2369.ok = true := Tree.ok_node (by decide +kernel) t2368_ok rfl
noncomputable def t2371 : Tree := .node Tree.nil 10956203674 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2371_ok : t2371.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2370 : Tree := .node t2369 10956203626 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2371
theorem t2370_ok : t2370.ok = true := Tree.ok_node (by decide +kernel) t2369_ok t2371_ok
noncomputable def t2373 : Tree := .node Tree.nil 10956204442 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2373_ok : t2373.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2375 : Tree := .node Tree.nil 10956213930 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2375_ok : t2375.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2374 : Tree := .node t2373 10956213674 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2375
theorem t2374_ok : t2374.ok = true := Tree.ok_node (by decide +kernel) t2373_ok t2375_ok
noncomputable def t2372 : Tree := .node t2370 10956204394 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2374
theorem t2372_ok : t2372.ok = true := Tree.ok_node (by decide +kernel) t2370_ok t2374_ok
noncomputable def t2367 : Tree := .node t2362 10956192362 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2372
theorem t2367_ok : t2367.ok = true := Tree.ok_node (by decide +kernel) t2362_ok t2372_ok
noncomputable def t2377 : Tree := .node Tree.nil 10956216938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2377_ok : t2377.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2378 : Tree := .node t2377 10956216986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2378_ok : t2378.ok = true := Tree.ok_node (by decide +kernel) t2377_ok rfl
noncomputable def t2380 : Tree := .node Tree.nil 10956229034 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2380_ok : t2380.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2379 : Tree := .node t2378 10956220074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2380
theorem t2379_ok : t2379.ok = true := Tree.ok_node (by decide +kernel) t2378_ok t2380_ok
noncomputable def t2382 : Tree := .node Tree.nil 10956231834 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2382_ok : t2382.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2383 : Tree := .node t2382 10956252010 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2383_ok : t2383.ok = true := Tree.ok_node (by decide +kernel) t2382_ok rfl
noncomputable def t2385 : Tree := .node Tree.nil 10956252778 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2385_ok : t2385.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2384 : Tree := .node t2383 10956252074 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2385
theorem t2384_ok : t2384.ok = true := Tree.ok_node (by decide +kernel) t2383_ok t2385_ok
noncomputable def t2381 : Tree := .node t2379 10956231274 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2384
theorem t2381_ok : t2381.ok = true := Tree.ok_node (by decide +kernel) t2379_ok t2384_ok
noncomputable def t2387 : Tree := .node Tree.nil 10956253610 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2387_ok : t2387.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2388 : Tree := .node t2387 10956255850 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2388_ok : t2388.ok = true := Tree.ok_node (by decide +kernel) t2387_ok rfl
noncomputable def t2390 : Tree := .node Tree.nil 10956261402 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 1))))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2390_ok : t2390.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2389 : Tree := .node t2388 10956256410 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2390
theorem t2389_ok : t2389.ok = true := Tree.ok_node (by decide +kernel) t2388_ok t2390_ok
noncomputable def t2392 : Tree := .node Tree.nil 10956261610 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2392_ok : t2392.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2394 : Tree := .node Tree.nil 10956261994 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2394_ok : t2394.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2393 : Tree := .node t2392 10956261786 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2394
theorem t2393_ok : t2393.ok = true := Tree.ok_node (by decide +kernel) t2392_ok t2394_ok
noncomputable def t2391 : Tree := .node t2389 10956261594 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2393
theorem t2391_ok : t2391.ok = true := Tree.ok_node (by decide +kernel) t2389_ok t2393_ok
noncomputable def t2386 : Tree := .node t2381 10956252826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2391
theorem t2386_ok : t2386.ok = true := Tree.ok_node (by decide +kernel) t2381_ok t2391_ok
noncomputable def t2376 : Tree := .node t2367 10956216746 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2386
theorem t2376_ok : t2376.ok = true := Tree.ok_node (by decide +kernel) t2367_ok t2386_ok
noncomputable def t2396 : Tree := .node Tree.nil 10956341658 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2396_ok : t2396.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2397 : Tree := .node t2396 10956342202 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2397_ok : t2397.ok = true := Tree.ok_node (by decide +kernel) t2396_ok rfl
noncomputable def t2399 : Tree := .node Tree.nil 10956343770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.lam (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2399_ok : t2399.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2398 : Tree := .node t2397 10956342234 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2399
theorem t2398_ok : t2398.ok = true := Tree.ok_node (by decide +kernel) t2397_ok t2399_ok
noncomputable def t2401 : Tree := .node Tree.nil 10956344170 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t2401_ok : t2401.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2402 : Tree := .node t2401 10956344234 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2402_ok : t2402.ok = true := Tree.ok_node (by decide +kernel) t2401_ok rfl
noncomputable def t2404 : Tree := .node Tree.nil 10956344554 (.app (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2404_ok : t2404.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2403 : Tree := .node t2402 10956344538 (.app (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) t2404
theorem t2403_ok : t2403.ok = true := Tree.ok_node (by decide +kernel) t2402_ok t2404_ok
noncomputable def t2400 : Tree := .node t2398 10956344154 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.spine 1 30) t2403
theorem t2400_ok : t2400.ok = true := Tree.ok_node (by decide +kernel) t2398_ok t2403_ok
noncomputable def t2406 : Tree := .node Tree.nil 10956344938 (.app (.lam (.app (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2406_ok : t2406.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2407 : Tree := .node t2406 10956344986 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2407_ok : t2407.ok = true := Tree.ok_node (by decide +kernel) t2406_ok rfl
noncomputable def t2409 : Tree := .node Tree.nil 10956347802 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2409_ok : t2409.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2408 : Tree := .node t2407 10956347754 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2409
theorem t2408_ok : t2408.ok = true := Tree.ok_node (by decide +kernel) t2407_ok t2409_ok
noncomputable def t2411 : Tree := .node Tree.nil 10956350378 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2411_ok : t2411.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2413 : Tree := .node Tree.nil 10956351130 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2413_ok : t2413.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2412 : Tree := .node t2411 10956351082 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2413
theorem t2412_ok : t2412.ok = true := Tree.ok_node (by decide +kernel) t2411_ok t2413_ok
noncomputable def t2410 : Tree := .node t2408 10956350314 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2412
theorem t2410_ok : t2410.ok = true := Tree.ok_node (by decide +kernel) t2408_ok t2412_ok
noncomputable def t2405 : Tree := .node t2400 10956344730 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2410
theorem t2405_ok : t2405.ok = true := Tree.ok_node (by decide +kernel) t2400_ok t2410_ok
noncomputable def t2415 : Tree := .node Tree.nil 10956354154 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2415_ok : t2415.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2416 : Tree := .node t2415 10956354714 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2416_ok : t2416.ok = true := Tree.ok_node (by decide +kernel) t2415_ok rfl
noncomputable def t2418 : Tree := .node Tree.nil 10956359914 (.app (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2418_ok : t2418.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2417 : Tree := .node t2416 10956359898 (.app (.lam (.app (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2418
theorem t2417_ok : t2417.ok = true := Tree.ok_node (by decide +kernel) t2416_ok t2418_ok
noncomputable def t2420 : Tree := .node Tree.nil 10956360298 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2420_ok : t2420.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2421 : Tree := .node t2420 10956360858 (.app (.lam (.app (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t2421_ok : t2421.ok = true := Tree.ok_node (by decide +kernel) t2420_ok rfl
noncomputable def t2423 : Tree := .node Tree.nil 11039987226 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t2423_ok : t2423.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2422 : Tree := .node t2421 10957672602 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2423
theorem t2422_ok : t2422.ok = true := Tree.ok_node (by decide +kernel) t2421_ok t2423_ok
noncomputable def t2419 : Tree := .node t2417 10956360090 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2422
theorem t2419_ok : t2419.ok = true := Tree.ok_node (by decide +kernel) t2417_ok t2422_ok
noncomputable def t2425 : Tree := .node Tree.nil 11040355866 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t2425_ok : t2425.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2426 : Tree := .node t2425 11041053210 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t2426_ok : t2426.ok = true := Tree.ok_node (by decide +kernel) t2425_ok rfl
noncomputable def t2428 : Tree := .node Tree.nil 11042705562 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t2428_ok : t2428.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2427 : Tree := .node t2426 11041610266 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) (.lam (.var 0))) [] (.spine 1 30) t2428
theorem t2427_ok : t2427.ok = true := Tree.ok_node (by decide +kernel) t2426_ok t2428_ok
noncomputable def t2430 : Tree := .node Tree.nil 11042819702 (.app (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t2430_ok : t2430.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2432 : Tree := .node Tree.nil 11287960090 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t2432_ok : t2432.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2431 : Tree := .node t2430 11042824602 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t2432
theorem t2431_ok : t2431.ok = true := Tree.ok_node (by decide +kernel) t2430_ok t2432_ok
noncomputable def t2429 : Tree := .node t2427 11042818998 (.app (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t2431
theorem t2429_ok : t2429.ok = true := Tree.ok_node (by decide +kernel) t2427_ok t2431_ok
noncomputable def t2424 : Tree := .node t2419 11040175642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) t2429
theorem t2424_ok : t2424.ok = true := Tree.ok_node (by decide +kernel) t2419_ok t2429_ok
noncomputable def t2414 : Tree := .node t2405 10956351914 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2424
theorem t2414_ok : t2414.ok = true := Tree.ok_node (by decide +kernel) t2405_ok t2424_ok
noncomputable def t2395 : Tree := .node t2376 10956262554 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2414
theorem t2395_ok : t2395.ok = true := Tree.ok_node (by decide +kernel) t2376_ok t2414_ok
noncomputable def t2357 : Tree := .node t2319 10956181354 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t2395
theorem t2357_ok : t2357.ok = true := Tree.ok_node (by decide +kernel) t2319_ok t2395_ok
noncomputable def t2281 : Tree := .node t2205 10952412570 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t2357
theorem t2281_ok : t2281.ok = true := Tree.ok_node (by decide +kernel) t2205_ok t2357_ok
noncomputable def t2129 : Tree := .node t1977 10924499306 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0, 0] (.spine 1 30) t2281
theorem t2129_ok : t2129.ok = true := Tree.ok_node (by decide +kernel) t1977_ok t2281_ok
noncomputable def t1825 : Tree := .node t1521 10792109722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1)))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t2129
theorem t1825_ok : t1825.ok = true := Tree.ok_node (by decide +kernel) t1521_ok t2129_ok
noncomputable def t1216 : Tree := .node t608 5378239002 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.lam (.var 0))))) [] (.spine 1 30) t1825
theorem t1216_ok : t1216.ok = true := Tree.ok_node (by decide +kernel) t608_ok t1825_ok
noncomputable def table : Tree := t1216
theorem table_ok : table.ok = true := t1216_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound33
