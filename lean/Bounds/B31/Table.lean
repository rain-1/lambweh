import BLC.Reg
namespace BLC.Bound31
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
noncomputable def t13 : Tree := .node t12 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t14
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok t14_ok
noncomputable def t16 : Tree := .node Tree.nil 24713754 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 2)) [] (.loop 30) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node t16 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t16_ok rfl
noncomputable def t19 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t18 : Tree := .node t17 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t19
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) t17_ok t19_ok
noncomputable def t15 : Tree := .node t13 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t18
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) t13_ok t18_ok
noncomputable def t10 : Tree := .node t5 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t15
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) t5_ok t15_ok
noncomputable def t21 : Tree := .node Tree.nil 42688026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 3) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1, 2]) Tree.nil
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t22 : Tree := .node t21 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) t21_ok rfl
noncomputable def t24 : Tree := .node Tree.nil 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t25 : Tree := .node t24 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) t24_ok rfl
noncomputable def t23 : Tree := .node t22 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t25
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t22_ok t25_ok
noncomputable def t27 : Tree := .node Tree.nil 42965530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 3)))) [] (.loop 30) Tree.nil
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t28 : Tree := .node t27 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) t27_ok rfl
noncomputable def t30 : Tree := .node Tree.nil 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t29 : Tree := .node t28 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t30
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) t28_ok t30_ok
noncomputable def t26 : Tree := .node t23 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t29
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) t23_ok t29_ok
noncomputable def t32 : Tree := .node Tree.nil 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t33 : Tree := .node t32 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) t32_ok rfl
noncomputable def t35 : Tree := .node Tree.nil 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t34 : Tree := .node t33 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t35
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t33_ok t35_ok
noncomputable def t37 : Tree := .node Tree.nil 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t38 : Tree := .node t37 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) t37_ok rfl
noncomputable def t40 : Tree := .node Tree.nil 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t39 : Tree := .node t38 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t40
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) t38_ok t40_ok
noncomputable def t36 : Tree := .node t34 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) t39
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t34_ok t39_ok
noncomputable def t31 : Tree := .node t26 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t36
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) t26_ok t36_ok
noncomputable def t20 : Tree := .node t10 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) t31
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) t10_ok t31_ok
noncomputable def t42 : Tree := .node Tree.nil 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t43 : Tree := .node t42 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) t42_ok rfl
noncomputable def t45 : Tree := .node Tree.nil 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t46 : Tree := .node t45 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) t45_ok rfl
noncomputable def t44 : Tree := .node t43 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t46
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok t46_ok
noncomputable def t48 : Tree := .node Tree.nil 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t49 : Tree := .node t48 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) t48_ok rfl
noncomputable def t51 : Tree := .node Tree.nil 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t50 : Tree := .node t49 85577882 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) t51
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) t49_ok t51_ok
noncomputable def t47 : Tree := .node t44 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t50
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) t44_ok t50_ok
noncomputable def t53 : Tree := .node Tree.nil 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t54 : Tree := .node t53 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) t53_ok rfl
noncomputable def t56 : Tree := .node Tree.nil 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t55 : Tree := .node t54 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t56
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) t54_ok t56_ok
noncomputable def t58 : Tree := .node Tree.nil 87628314 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 2))) [] (.loop 30) Tree.nil
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t59 : Tree := .node t58 90774042 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) t58_ok rfl
noncomputable def t61 : Tree := .node Tree.nil 93415962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t60 : Tree := .node t59 93353498 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t61
theorem t60_ok : t60.ok = true := Tree.ok_node (by decide +kernel) t59_ok t61_ok
noncomputable def t57 : Tree := .node t55 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t60
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) t55_ok t60_ok
noncomputable def t52 : Tree := .node t47 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t57
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) t47_ok t57_ok
noncomputable def t63 : Tree := .node Tree.nil 93430122 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t63_ok : t63.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t64 : Tree := .node t63 93430170 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t64_ok : t64.ok = true := Tree.ok_node (by decide +kernel) t63_ok rfl
noncomputable def t66 : Tree := .node Tree.nil 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t67 : Tree := .node t66 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) t66_ok rfl
noncomputable def t65 : Tree := .node t64 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t67
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) t64_ok t67_ok
noncomputable def t69 : Tree := .node Tree.nil 168739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t70 : Tree := .node t69 168739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) t69_ok rfl
noncomputable def t72 : Tree := .node Tree.nil 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t71 : Tree := .node t70 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t72
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) t70_ok t72_ok
noncomputable def t68 : Tree := .node t65 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t71
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) t65_ok t71_ok
noncomputable def t74 : Tree := .node Tree.nil 170367514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 3))))) [] (.loop 30) Tree.nil
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t75 : Tree := .node t74 170612250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) Tree.nil
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) t74_ok rfl
noncomputable def t77 : Tree := .node Tree.nil 170710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t76 : Tree := .node t75 170613274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) t77
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) t75_ok t77_ok
noncomputable def t79 : Tree := .node Tree.nil 170736154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t80 : Tree := .node t79 170738390 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) t79_ok rfl
noncomputable def t82 : Tree := .node Tree.nil 170745974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t81 : Tree := .node t80 170738586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t82
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) t80_ok t82_ok
noncomputable def t78 : Tree := .node t76 170735130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t81
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) t76_ok t81_ok
noncomputable def t73 : Tree := .node t68 170112538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) t78
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) t68_ok t78_ok
noncomputable def t62 : Tree := .node t52 93428250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) t73
theorem t62_ok : t62.ok = true := Tree.ok_node (by decide +kernel) t52_ok t73_ok
noncomputable def t41 : Tree := .node t20 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t62
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) t20_ok t62_ok
noncomputable def t84 : Tree := .node Tree.nil 170746266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t85 : Tree := .node t84 170760730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) Tree.nil
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) t84_ok rfl
noncomputable def t87 : Tree := .node Tree.nil 170826266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t88 : Tree := .node t87 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) t87_ok rfl
noncomputable def t86 : Tree := .node t85 170813978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t88
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) t85_ok t88_ok
noncomputable def t90 : Tree := .node Tree.nil 171131606 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t91 : Tree := .node t90 171131802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) t90_ok rfl
noncomputable def t93 : Tree := .node Tree.nil 171167898 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 2)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t92 : Tree := .node t91 171153946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) t93
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) t91_ok t93_ok
noncomputable def t89 : Tree := .node t86 171103770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) t92
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t86_ok t92_ok
noncomputable def t95 : Tree := .node Tree.nil 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t96 : Tree := .node t95 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) t95_ok rfl
noncomputable def t98 : Tree := .node Tree.nil 171191130 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t97 : Tree := .node t96 171191126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t98
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) t96_ok t98_ok
noncomputable def t100 : Tree := .node Tree.nil 171191606 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t101 : Tree := .node t100 171191610 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) t100_ok rfl
noncomputable def t103 : Tree := .node Tree.nil 171191914 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node t101 171191706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t103
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) t101_ok t103_ok
noncomputable def t99 : Tree := .node t97 171191510 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t102
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) t97_ok t102_ok
noncomputable def t94 : Tree := .node t89 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t99
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) t89_ok t99_ok
noncomputable def t105 : Tree := .node Tree.nil 171193046 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t106 : Tree := .node t105 171193242 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) t105_ok rfl
noncomputable def t108 : Tree := .node Tree.nil 171194778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t109 : Tree := .node t108 171534874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) t108_ok rfl
noncomputable def t107 : Tree := .node t106 171194730 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t109
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) t106_ok t109_ok
noncomputable def t111 : Tree := .node Tree.nil 171548790 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) Tree.nil
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t112 : Tree := .node t111 171549034 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) Tree.nil
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) t111_ok rfl
noncomputable def t114 : Tree := .node Tree.nil 182000154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 1) (.var 0))) [] (.loop 30) Tree.nil
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t113 : Tree := .node t112 171549082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t114
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) t112_ok t114_ok
noncomputable def t110 : Tree := .node t107 171547162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) t113
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) t107_ok t113_ok
noncomputable def t116 : Tree := .node Tree.nil 186832410 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t117 : Tree := .node t116 186882586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) t116_ok rfl
noncomputable def t119 : Tree := .node Tree.nil 194016794 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 1)) [] (.loop 30) Tree.nil
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t118 : Tree := .node t117 188291610 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) (.var 0)) [] (.loop 30) t119
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) t117_ok t119_ok
noncomputable def t121 : Tree := .node Tree.nil 194091546 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t122 : Tree := .node t121 194093418 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) Tree.nil
theorem t122_ok : t122.ok = true := Tree.ok_node (by decide +kernel) t121_ok rfl
noncomputable def t124 : Tree := .node Tree.nil 194583066 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 1)) [] (.loop 30) Tree.nil
theorem t124_ok : t124.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t123 : Tree := .node t122 194093466 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) t124
theorem t123_ok : t123.ok = true := Tree.ok_node (by decide +kernel) t122_ok t124_ok
noncomputable def t120 : Tree := .node t118 194079258 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 1)) [] (.loop 30) t123
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) t118_ok t123_ok
noncomputable def t115 : Tree := .node t110 183048730 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 1))) [] (.loop 30) t120
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) t110_ok t120_ok
noncomputable def t104 : Tree := .node t94 171191962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t115
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) t94_ok t115_ok
noncomputable def t126 : Tree := .node Tree.nil 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t126_ok : t126.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t127 : Tree := .node t126 337079834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 2) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [1]) Tree.nil
theorem t127_ok : t127.ok = true := Tree.ok_node (by decide +kernel) t126_ok rfl
noncomputable def t129 : Tree := .node Tree.nil 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t129_ok : t129.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t130 : Tree := .node t129 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t130_ok : t130.ok = true := Tree.ok_node (by decide +kernel) t129_ok rfl
noncomputable def t128 : Tree := .node t127 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t130
theorem t128_ok : t128.ok = true := Tree.ok_node (by decide +kernel) t127_ok t130_ok
noncomputable def t132 : Tree := .node Tree.nil 339286554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 2)))) [] (.loop 30) Tree.nil
theorem t132_ok : t132.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t133 : Tree := .node t132 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t133_ok : t133.ok = true := Tree.ok_node (by decide +kernel) t132_ok rfl
noncomputable def t135 : Tree := .node Tree.nil 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t135_ok : t135.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t134 : Tree := .node t133 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t135
theorem t134_ok : t134.ok = true := Tree.ok_node (by decide +kernel) t133_ok t135_ok
noncomputable def t131 : Tree := .node t128 337540634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 2))))) [] (.loop 30) t134
theorem t131_ok : t131.ok = true := Tree.ok_node (by decide +kernel) t128_ok t134_ok
noncomputable def t137 : Tree := .node Tree.nil 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t137_ok : t137.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t138 : Tree := .node t137 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t138_ok : t138.ok = true := Tree.ok_node (by decide +kernel) t137_ok rfl
noncomputable def t140 : Tree := .node Tree.nil 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t140_ok : t140.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t139 : Tree := .node t138 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t140
theorem t139_ok : t139.ok = true := Tree.ok_node (by decide +kernel) t138_ok t140_ok
noncomputable def t142 : Tree := .node Tree.nil 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t142_ok : t142.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t143 : Tree := .node t142 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t143_ok : t143.ok = true := Tree.ok_node (by decide +kernel) t142_ok rfl
noncomputable def t145 : Tree := .node Tree.nil 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t145_ok : t145.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t144 : Tree := .node t143 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t145
theorem t144_ok : t144.ok = true := Tree.ok_node (by decide +kernel) t143_ok t145_ok
noncomputable def t141 : Tree := .node t139 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t144
theorem t141_ok : t141.ok = true := Tree.ok_node (by decide +kernel) t139_ok t144_ok
noncomputable def t136 : Tree := .node t131 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) t141
theorem t136_ok : t136.ok = true := Tree.ok_node (by decide +kernel) t131_ok t141_ok
noncomputable def t147 : Tree := .node Tree.nil 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t147_ok : t147.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t148 : Tree := .node t147 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t148_ok : t148.ok = true := Tree.ok_node (by decide +kernel) t147_ok rfl
noncomputable def t150 : Tree := .node Tree.nil 341227034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0]) Tree.nil
theorem t150_ok : t150.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t151 : Tree := .node t150 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.var 0)))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.var 0)))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) Tree.nil
theorem t151_ok : t151.ok = true := Tree.ok_node (by decide +kernel) t150_ok rfl
noncomputable def t149 : Tree := .node t148 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t151
theorem t149_ok : t149.ok = true := Tree.ok_node (by decide +kernel) t148_ok t151_ok
noncomputable def t153 : Tree := .node Tree.nil 341472794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t153_ok : t153.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t154 : Tree := .node t153 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t154_ok : t154.ok = true := Tree.ok_node (by decide +kernel) t153_ok rfl
noncomputable def t156 : Tree := .node Tree.nil 341492634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t156_ok : t156.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t155 : Tree := .node t154 341492438 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [0]) t156
theorem t155_ok : t155.ok = true := Tree.ok_node (by decide +kernel) t154_ok t156_ok
noncomputable def t152 : Tree := .node t149 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t155
theorem t152_ok : t152.ok = true := Tree.ok_node (by decide +kernel) t149_ok t155_ok
noncomputable def t158 : Tree := .node Tree.nil 341678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t158_ok : t158.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t159 : Tree := .node t158 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t159_ok : t159.ok = true := Tree.ok_node (by decide +kernel) t158_ok rfl
noncomputable def t161 : Tree := .node Tree.nil 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t161_ok : t161.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t160 : Tree := .node t159 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t161
theorem t160_ok : t160.ok = true := Tree.ok_node (by decide +kernel) t159_ok t161_ok
noncomputable def t163 : Tree := .node Tree.nil 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t163_ok : t163.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t164 : Tree := .node t163 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t164_ok : t164.ok = true := Tree.ok_node (by decide +kernel) t163_ok rfl
noncomputable def t166 : Tree := .node Tree.nil 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t166_ok : t166.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t165 : Tree := .node t164 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t166
theorem t165_ok : t165.ok = true := Tree.ok_node (by decide +kernel) t164_ok t166_ok
noncomputable def t162 : Tree := .node t160 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t165
theorem t162_ok : t162.ok = true := Tree.ok_node (by decide +kernel) t160_ok t165_ok
noncomputable def t157 : Tree := .node t152 341628442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.rcyc [1, 0, 0] [0]) t162
theorem t157_ok : t157.ok = true := Tree.ok_node (by decide +kernel) t152_ok t162_ok
noncomputable def t146 : Tree := .node t136 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t157
theorem t146_ok : t146.ok = true := Tree.ok_node (by decide +kernel) t136_ok t157_ok
noncomputable def t125 : Tree := .node t104 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t146
theorem t125_ok : t125.ok = true := Tree.ok_node (by decide +kernel) t104_ok t146_ok
noncomputable def t83 : Tree := .node t41 170746218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) t125
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) t41_ok t125_ok
noncomputable def t168 : Tree := .node Tree.nil 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t168_ok : t168.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t169 : Tree := .node t168 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t169_ok : t169.ok = true := Tree.ok_node (by decide +kernel) t168_ok rfl
noncomputable def t171 : Tree := .node Tree.nil 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t171_ok : t171.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t172 : Tree := .node t171 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t172_ok : t172.ok = true := Tree.ok_node (by decide +kernel) t171_ok rfl
noncomputable def t170 : Tree := .node t169 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t172
theorem t170_ok : t170.ok = true := Tree.ok_node (by decide +kernel) t169_ok t172_ok
noncomputable def t174 : Tree := .node Tree.nil 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t174_ok : t174.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t175 : Tree := .node t174 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t175_ok : t175.ok = true := Tree.ok_node (by decide +kernel) t174_ok rfl
noncomputable def t177 : Tree := .node Tree.nil 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t177_ok : t177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t176 : Tree := .node t175 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t177
theorem t176_ok : t176.ok = true := Tree.ok_node (by decide +kernel) t175_ok t177_ok
noncomputable def t173 : Tree := .node t170 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t176
theorem t173_ok : t173.ok = true := Tree.ok_node (by decide +kernel) t170_ok t176_ok
noncomputable def t179 : Tree := .node Tree.nil 343070234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t179_ok : t179.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t180 : Tree := .node t179 343098070 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 1] (.loop 30) Tree.nil
theorem t180_ok : t180.ok = true := Tree.ok_node (by decide +kernel) t179_ok rfl
noncomputable def t182 : Tree := .node Tree.nil 343120410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t182_ok : t182.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t181 : Tree := .node t180 343098266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) t182
theorem t181_ok : t181.ok = true := Tree.ok_node (by decide +kernel) t180_ok t182_ok
noncomputable def t184 : Tree := .node Tree.nil 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t184_ok : t184.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t185 : Tree := .node t184 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t185_ok : t185.ok = true := Tree.ok_node (by decide +kernel) t184_ok rfl
noncomputable def t187 : Tree := .node Tree.nil 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t187_ok : t187.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t186 : Tree := .node t185 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t187
theorem t186_ok : t186.ok = true := Tree.ok_node (by decide +kernel) t185_ok t187_ok
noncomputable def t183 : Tree := .node t181 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t186
theorem t183_ok : t183.ok = true := Tree.ok_node (by decide +kernel) t181_ok t186_ok
noncomputable def t178 : Tree := .node t173 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t183
theorem t178_ok : t178.ok = true := Tree.ok_node (by decide +kernel) t173_ok t183_ok
noncomputable def t189 : Tree := .node Tree.nil 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t189_ok : t189.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t190 : Tree := .node t189 355015194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t190_ok : t190.ok = true := Tree.ok_node (by decide +kernel) t189_ok rfl
noncomputable def t192 : Tree := .node Tree.nil 373594650 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t192_ok : t192.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t193 : Tree := .node t192 373720218 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t193_ok : t193.ok = true := Tree.ok_node (by decide +kernel) t192_ok rfl
noncomputable def t191 : Tree := .node t190 373582362 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) t193
theorem t191_ok : t191.ok = true := Tree.ok_node (by decide +kernel) t190_ok t193_ok
noncomputable def t195 : Tree := .node Tree.nil 672733722 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t195_ok : t195.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t196 : Tree := .node t195 673412634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))), (0, (.lam (.app (.ref 0) (.lam (.app (.ref 0) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t196_ok : t196.ok = true := Tree.ok_node (by decide +kernel) t195_ok rfl
noncomputable def t198 : Tree := .node Tree.nil 673609242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t198_ok : t198.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t197 : Tree := .node t196 673437210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) t198
theorem t197_ok : t197.ok = true := Tree.ok_node (by decide +kernel) t196_ok t198_ok
noncomputable def t194 : Tree := .node t191 373889562 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.var 0)) [] (.loop 30) t197
theorem t194_ok : t194.ok = true := Tree.ok_node (by decide +kernel) t191_ok t197_ok
noncomputable def t200 : Tree := .node Tree.nil 674455962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t200_ok : t200.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t201 : Tree := .node t200 674472346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t201_ok : t201.ok = true := Tree.ok_node (by decide +kernel) t200_ok rfl
noncomputable def t203 : Tree := .node Tree.nil 674508442 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t203_ok : t203.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t202 : Tree := .node t201 674508090 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t203
theorem t202_ok : t202.ok = true := Tree.ok_node (by decide +kernel) t201_ok t203_ok
noncomputable def t205 : Tree := .node Tree.nil 674869402 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t205_ok : t205.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t206 : Tree := .node t205 674957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t206_ok : t206.ok = true := Tree.ok_node (by decide +kernel) t205_ok rfl
noncomputable def t208 : Tree := .node Tree.nil 674957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t208_ok : t208.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t207 : Tree := .node t206 674957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t208
theorem t207_ok : t207.ok = true := Tree.ok_node (by decide +kernel) t206_ok t208_ok
noncomputable def t204 : Tree := .node t202 674865562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t207
theorem t204_ok : t204.ok = true := Tree.ok_node (by decide +kernel) t202_ok t207_ok
noncomputable def t199 : Tree := .node t194 674448186 (.app (.lam (.app (.app (.var 0) (.var 1)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t204
theorem t199_ok : t199.ok = true := Tree.ok_node (by decide +kernel) t194_ok t204_ok
noncomputable def t188 : Tree := .node t178 345578010 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 0))) [] (.loop 30) t199
theorem t188_ok : t188.ok = true := Tree.ok_node (by decide +kernel) t178_ok t199_ok
noncomputable def t210 : Tree := .node Tree.nil 679721498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t210_ok : t210.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t211 : Tree := .node t210 679729690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t211_ok : t211.ok = true := Tree.ok_node (by decide +kernel) t210_ok rfl
noncomputable def t213 : Tree := .node Tree.nil 680221210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t213_ok : t213.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t214 : Tree := .node t213 680225306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t214_ok : t214.ok = true := Tree.ok_node (by decide +kernel) t213_ok rfl
noncomputable def t212 : Tree := .node t211 679975450 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 3)))))) [] (.loop 30) t214
theorem t212_ok : t212.ok = true := Tree.ok_node (by decide +kernel) t211_ok t214_ok
noncomputable def t216 : Tree := .node Tree.nil 680319514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) Tree.nil
theorem t216_ok : t216.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t217 : Tree := .node t216 680323610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t217_ok : t217.ok = true := Tree.ok_node (by decide +kernel) t216_ok rfl
noncomputable def t219 : Tree := .node Tree.nil 680346522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t219_ok : t219.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t218 : Tree := .node t217 680346326 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [0, 1] (.loop 30) t219
theorem t218_ok : t218.ok = true := Tree.ok_node (by decide +kernel) t217_ok t219_ok
noncomputable def t215 : Tree := .node t212 680241690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) t218
theorem t215_ok : t215.ok = true := Tree.ok_node (by decide +kernel) t212_ok t218_ok
noncomputable def t221 : Tree := .node Tree.nil 680370294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t221_ok : t221.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t222 : Tree := .node t221 680370538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t222_ok : t222.ok = true := Tree.ok_node (by decide +kernel) t221_ok rfl
noncomputable def t224 : Tree := .node Tree.nil 680421914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t224_ok : t224.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t223 : Tree := .node t222 680370586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t224
theorem t223_ok : t223.ok = true := Tree.ok_node (by decide +kernel) t222_ok t224_ok
noncomputable def t226 : Tree := .node Tree.nil 680435830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t226_ok : t226.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t227 : Tree := .node t226 680436074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t227_ok : t227.ok = true := Tree.ok_node (by decide +kernel) t226_ok rfl
noncomputable def t229 : Tree := .node Tree.nil 680711706 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t229_ok : t229.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t228 : Tree := .node t227 680436122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t229
theorem t228_ok : t228.ok = true := Tree.ok_node (by decide +kernel) t227_ok t229_ok
noncomputable def t225 : Tree := .node t223 680434202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t228
theorem t225_ok : t225.ok = true := Tree.ok_node (by decide +kernel) t223_ok t228_ok
noncomputable def t220 : Tree := .node t215 680368666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) t225
theorem t220_ok : t220.ok = true := Tree.ok_node (by decide +kernel) t215_ok t225_ok
noncomputable def t231 : Tree := .node Tree.nil 680739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t231_ok : t231.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t232 : Tree := .node t231 680761882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t232_ok : t232.ok = true := Tree.ok_node (by decide +kernel) t231_ok rfl
noncomputable def t234 : Tree := .node Tree.nil 681155098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t234_ok : t234.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t235 : Tree := .node t234 681156726 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t235_ok : t235.ok = true := Tree.ok_node (by decide +kernel) t234_ok rfl
noncomputable def t233 : Tree := .node t232 681142810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) t235
theorem t233_ok : t233.ok = true := Tree.ok_node (by decide +kernel) t232_ok t235_ok
noncomputable def t237 : Tree := .node Tree.nil 681157018 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) Tree.nil
theorem t237_ok : t237.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t238 : Tree := .node t237 681793050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [0, 0, 1, 0, 1] (.loop 30) Tree.nil
theorem t238_ok : t238.ok = true := Tree.ok_node (by decide +kernel) t237_ok rfl
noncomputable def t240 : Tree := .node Tree.nil 681814554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t240_ok : t240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t239 : Tree := .node t238 681798170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t240
theorem t239_ok : t239.ok = true := Tree.ok_node (by decide +kernel) t238_ok t240_ok
noncomputable def t236 : Tree := .node t233 681156970 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) t239
theorem t236_ok : t236.ok = true := Tree.ok_node (by decide +kernel) t233_ok t239_ok
noncomputable def t242 : Tree := .node Tree.nil 681941530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t242_ok : t242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t243 : Tree := .node t242 681994778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t243_ok : t243.ok = true := Tree.ok_node (by decide +kernel) t242_ok rfl
noncomputable def t245 : Tree := .node Tree.nil 682008694 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t245_ok : t245.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t244 : Tree := .node t243 682007066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) t245
theorem t244_ok : t244.ok = true := Tree.ok_node (by decide +kernel) t243_ok t245_ok
noncomputable def t247 : Tree := .node Tree.nil 682008986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t247_ok : t247.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t248 : Tree := .node t247 682207770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 4)] 0) Tree.nil
theorem t248_ok : t248.ok = true := Tree.ok_node (by decide +kernel) t247_ok rfl
noncomputable def t250 : Tree := .node Tree.nil 682923546 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t250_ok : t250.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t249 : Tree := .node t248 682781210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) t250
theorem t249_ok : t249.ok = true := Tree.ok_node (by decide +kernel) t248_ok t250_ok
noncomputable def t246 : Tree := .node t244 682008938 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 2))), (3, (.lam (.ref 2))), (4, (.app (.ref 2) (.ref 3))), (0, (.app (.ref 2) (.ref 4))), (5, (.lam (.ref 1))), (6, (.app (.ref 1) (.ref 5))), (0, (.app (.app (.ref 1) (.ref 6)) (.ref 4))), (7, (.lam (.ref 6))), (8, (.app (.ref 6) (.ref 7))), (0, (.app (.app (.ref 6) (.ref 8)) (.ref 4))), (9, (.lam (.ref 8))), (10, (.app (.ref 8) (.ref 9))), (0, (.app (.app (.ref 8) (.ref 10)) (.ref 4))), (11, (.lam (.ref 10))), (12, (.app (.ref 10) (.ref 11))), (0, (.app (.app (.ref 10) (.ref 12)) (.ref 4))), (11, (.lam (.ref 12))), (12, (.app (.ref 12) (.ref 11))), (0, (.app (.app (.ref 12) (.ref 12)) (.ref 4)))] [(6, 1), (8, 1), (10, 1), (12, 1)] 0) t249
theorem t246_ok : t246.ok = true := Tree.ok_node (by decide +kernel) t244_ok t249_ok
noncomputable def t241 : Tree := .node t236 681891354 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0, 0] (.rcyc [1, 0, 0] [0]) t246
theorem t241_ok : t241.ok = true := Tree.ok_node (by decide +kernel) t236_ok t246_ok
noncomputable def t230 : Tree := .node t220 680739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 1] (.loop 30) t241
theorem t230_ok : t230.ok = true := Tree.ok_node (by decide +kernel) t220_ok t241_ok
noncomputable def t209 : Tree := .node t188 679582234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) t230
theorem t209_ok : t209.ok = true := Tree.ok_node (by decide +kernel) t188_ok t230_ok
noncomputable def t252 : Tree := .node Tree.nil 682938522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t252_ok : t252.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t253 : Tree := .node t252 682952922 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t253_ok : t253.ok = true := Tree.ok_node (by decide +kernel) t252_ok rfl
noncomputable def t255 : Tree := .node Tree.nil 682953114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t255_ok : t255.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t256 : Tree := .node t255 682953322 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t256_ok : t256.ok = true := Tree.ok_node (by decide +kernel) t255_ok rfl
noncomputable def t254 : Tree := .node t253 682952938 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 1 30) t256
theorem t254_ok : t254.ok = true := Tree.ok_node (by decide +kernel) t253_ok t256_ok
noncomputable def t258 : Tree := .node Tree.nil 682984602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t258_ok : t258.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t259 : Tree := .node t258 684216474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t259_ok : t259.ok = true := Tree.ok_node (by decide +kernel) t258_ok rfl
noncomputable def t261 : Tree := .node Tree.nil 684255770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t261_ok : t261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t260 : Tree := .node t259 684251674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t261
theorem t260_ok : t260.ok = true := Tree.ok_node (by decide +kernel) t259_ok t261_ok
noncomputable def t257 : Tree := .node t254 682953882 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t260
theorem t257_ok : t257.ok = true := Tree.ok_node (by decide +kernel) t254_ok t260_ok
noncomputable def t263 : Tree := .node Tree.nil 684302454 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t263_ok : t263.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t264 : Tree := .node t263 684302698 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t264_ok : t264.ok = true := Tree.ok_node (by decide +kernel) t263_ok rfl
noncomputable def t266 : Tree := .node Tree.nil 684314778 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 2))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t266_ok : t266.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t265 : Tree := .node t264 684302746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t266
theorem t265_ok : t265.ok = true := Tree.ok_node (by decide +kernel) t264_ok t266_ok
noncomputable def t268 : Tree := .node Tree.nil 684413082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t268_ok : t268.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t269 : Tree := .node t268 684497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t269_ok : t269.ok = true := Tree.ok_node (by decide +kernel) t268_ok rfl
noncomputable def t271 : Tree := .node Tree.nil 684524150 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t271_ok : t271.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t270 : Tree := .node t269 684511386 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t271
theorem t270_ok : t270.ok = true := Tree.ok_node (by decide +kernel) t269_ok t271_ok
noncomputable def t267 : Tree := .node t265 684354074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) t270
theorem t267_ok : t267.ok = true := Tree.ok_node (by decide +kernel) t265_ok t270_ok
noncomputable def t262 : Tree := .node t257 684300826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t267
theorem t262_ok : t262.ok = true := Tree.ok_node (by decide +kernel) t257_ok t267_ok
noncomputable def t273 : Tree := .node Tree.nil 684525802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t273_ok : t273.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t274 : Tree := .node t273 684525978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t274_ok : t274.ok = true := Tree.ok_node (by decide +kernel) t273_ok rfl
noncomputable def t276 : Tree := .node Tree.nil 684526746 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t276_ok : t276.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t277 : Tree := .node t276 684753306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t277_ok : t277.ok = true := Tree.ok_node (by decide +kernel) t276_ok rfl
noncomputable def t275 : Tree := .node t274 684526186 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t277
theorem t275_ok : t275.ok = true := Tree.ok_node (by decide +kernel) t274_ok t277_ok
noncomputable def t279 : Tree := .node Tree.nil 684756634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t279_ok : t279.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t280 : Tree := .node t279 684759402 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t280_ok : t280.ok = true := Tree.ok_node (by decide +kernel) t279_ok rfl
noncomputable def t282 : Tree := .node Tree.nil 684761962 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t282_ok : t282.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t281 : Tree := .node t280 684759450 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t282
theorem t281_ok : t281.ok = true := Tree.ok_node (by decide +kernel) t280_ok t282_ok
noncomputable def t278 : Tree := .node t275 684756378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t281
theorem t278_ok : t278.ok = true := Tree.ok_node (by decide +kernel) t275_ok t281_ok
noncomputable def t284 : Tree := .node Tree.nil 684762730 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t284_ok : t284.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t285 : Tree := .node t284 684762778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t285_ok : t285.ok = true := Tree.ok_node (by decide +kernel) t284_ok rfl
noncomputable def t287 : Tree := .node Tree.nil 684765802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t287_ok : t287.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t286 : Tree := .node t285 684763562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t287
theorem t286_ok : t286.ok = true := Tree.ok_node (by decide +kernel) t285_ok t287_ok
noncomputable def t289 : Tree := .node Tree.nil 684771546 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t289_ok : t289.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t290 : Tree := .node t289 684771562 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t290_ok : t290.ok = true := Tree.ok_node (by decide +kernel) t289_ok rfl
noncomputable def t292 : Tree := .node Tree.nil 684771946 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t292_ok : t292.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t291 : Tree := .node t290 684771738 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t292
theorem t291_ok : t291.ok = true := Tree.ok_node (by decide +kernel) t290_ok t292_ok
noncomputable def t288 : Tree := .node t286 684766362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t291
theorem t288_ok : t288.ok = true := Tree.ok_node (by decide +kernel) t286_ok t291_ok
noncomputable def t283 : Tree := .node t278 684762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t288
theorem t283_ok : t283.ok = true := Tree.ok_node (by decide +kernel) t278_ok t288_ok
noncomputable def t272 : Tree := .node t262 684525786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t283
theorem t272_ok : t272.ok = true := Tree.ok_node (by decide +kernel) t262_ok t283_ok
noncomputable def t294 : Tree := .node Tree.nil 685316634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.var 0)))) [] (.loop 30) Tree.nil
theorem t294_ok : t294.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t295 : Tree := .node t294 686058010 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t295_ok : t295.ok = true := Tree.ok_node (by decide +kernel) t294_ok rfl
noncomputable def t297 : Tree := .node Tree.nil 686195866 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t297_ok : t297.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t298 : Tree := .node t297 686365210 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 1)))) [] (.loop 30) Tree.nil
theorem t298_ok : t298.ok = true := Tree.ok_node (by decide +kernel) t297_ok rfl
noncomputable def t296 : Tree := .node t295 686070298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 1)))) [] (.loop 30) t298
theorem t296_ok : t296.ok = true := Tree.ok_node (by decide +kernel) t295_ok t298_ok
noncomputable def t300 : Tree := .node Tree.nil 690199066 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t300_ok : t300.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t301 : Tree := .node t300 697333274 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t301_ok : t301.ok = true := Tree.ok_node (by decide +kernel) t300_ok rfl
noncomputable def t303 : Tree := .node Tree.nil 697408026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 1))) [] (.spine 1 30) Tree.nil
theorem t303_ok : t303.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t302 : Tree := .node t301 697395738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 1))) [] (.spine 1 30) t303
theorem t302_ok : t302.ok = true := Tree.ok_node (by decide +kernel) t301_ok t303_ok
noncomputable def t299 : Tree := .node t296 690148890 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [0, 0, 0] (.rcyc [1, 0] [0]) t302
theorem t299_ok : t299.ok = true := Tree.ok_node (by decide +kernel) t296_ok t302_ok
noncomputable def t305 : Tree := .node Tree.nil 697409946 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t305_ok : t305.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t306 : Tree := .node t305 697899546 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t306_ok : t306.ok = true := Tree.ok_node (by decide +kernel) t305_ok rfl
noncomputable def t308 : Tree := .node Tree.nil 747166234 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t308_ok : t308.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t307 : Tree := .node t306 711531034 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 1)))) [] (.loop 30) t308
theorem t307_ok : t307.ok = true := Tree.ok_node (by decide +kernel) t306_ok t308_ok
noncomputable def t310 : Tree := .node Tree.nil 747215386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t310_ok : t310.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t311 : Tree := .node t310 747268634 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.var 0)) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t311_ok : t311.ok = true := Tree.ok_node (by decide +kernel) t310_ok rfl
noncomputable def t313 : Tree := .node Tree.nil 747425946 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t313_ok : t313.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t312 : Tree := .node t311 747411994 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.var 0)) [] (.loop 30) t313
theorem t312_ok : t312.ok = true := Tree.ok_node (by decide +kernel) t311_ok t313_ok
noncomputable def t309 : Tree := .node t307 747170330 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.var 0)) [] (.loop 30) t312
theorem t309_ok : t309.ok = true := Tree.ok_node (by decide +kernel) t307_ok t312_ok
noncomputable def t304 : Tree := .node t299 697409898 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) t309
theorem t304_ok : t304.ok = true := Tree.ok_node (by decide +kernel) t299_ok t309_ok
noncomputable def t315 : Tree := .node Tree.nil 747440746 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t315_ok : t315.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t316 : Tree := .node t315 747441306 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t316_ok : t316.ok = true := Tree.ok_node (by decide +kernel) t315_ok rfl
noncomputable def t318 : Tree := .node Tree.nil 1342692890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.lam (.app (.var 3) (.var 3))))))) [] (.loop 30) Tree.nil
theorem t318_ok : t318.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t317 : Tree := .node t316 748231194 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) (.var 0)) [] (.loop 30) t318
theorem t317_ok : t317.ok = true := Tree.ok_node (by decide +kernel) t316_ok t318_ok
noncomputable def t320 : Tree := .node Tree.nil 1343335962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t320_ok : t320.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t321 : Tree := .node t320 1343732250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 0) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t321_ok : t321.ok = true := Tree.ok_node (by decide +kernel) t320_ok rfl
noncomputable def t323 : Tree := .node Tree.nil 1344200822 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t323_ok : t323.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t322 : Tree := .node t321 1343876634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 0)))))) [] (.loop 30) t323
theorem t322_ok : t322.ok = true := Tree.ok_node (by decide +kernel) t321_ok t323_ok
noncomputable def t319 : Tree := .node t317 1342773786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 0)))))) [] (.loop 30) t322
theorem t319_ok : t319.ok = true := Tree.ok_node (by decide +kernel) t317_ok t322_ok
noncomputable def t325 : Tree := .node Tree.nil 1344201114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t325_ok : t325.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t326 : Tree := .node t325 1345919514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t326_ok : t326.ok = true := Tree.ok_node (by decide +kernel) t325_ok rfl
noncomputable def t328 : Tree := .node Tree.nil 1346877978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 1, 0] []) Tree.nil
theorem t328_ok : t328.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t327 : Tree := .node t326 1346532890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 0))))))) [] (.loop 30) t328
theorem t327_ok : t327.ok = true := Tree.ok_node (by decide +kernel) t326_ok t328_ok
noncomputable def t330 : Tree := .node Tree.nil 1347906074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 1, 1] []) Tree.nil
theorem t330_ok : t330.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t331 : Tree := .node t330 1348065818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t331_ok : t331.ok = true := Tree.ok_node (by decide +kernel) t330_ok rfl
noncomputable def t333 : Tree := .node Tree.nil 1348311578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t333_ok : t333.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t332 : Tree := .node t331 1348105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0)))))) [] (.loop 30) t333
theorem t332_ok : t332.ok = true := Tree.ok_node (by decide +kernel) t331_ok t333_ok
noncomputable def t329 : Tree := .node t327 1347319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2)))))) [] (.loop 30) t332
theorem t329_ok : t329.ok = true := Tree.ok_node (by decide +kernel) t327_ok t332_ok
noncomputable def t324 : Tree := .node t319 1344201066 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t329
theorem t324_ok : t324.ok = true := Tree.ok_node (by decide +kernel) t319_ok t329_ok
noncomputable def t314 : Tree := .node t304 747440538 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t324
theorem t314_ok : t314.ok = true := Tree.ok_node (by decide +kernel) t304_ok t324_ok
noncomputable def t293 : Tree := .node t272 684772506 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t314
theorem t293_ok : t293.ok = true := Tree.ok_node (by decide +kernel) t272_ok t314_ok
noncomputable def t251 : Tree := .node t209 682924570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) t293
theorem t251_ok : t251.ok = true := Tree.ok_node (by decide +kernel) t209_ok t293_ok
noncomputable def t167 : Tree := .node t83 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t251
theorem t167_ok : t167.ok = true := Tree.ok_node (by decide +kernel) t83_ok t251_ok
noncomputable def t335 : Tree := .node Tree.nil 1348313450 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t335_ok : t335.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t336 : Tree := .node t335 1348313498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t336_ok : t336.ok = true := Tree.ok_node (by decide +kernel) t335_ok rfl
noncomputable def t338 : Tree := .node Tree.nil 1348852250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t338_ok : t338.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t339 : Tree := .node t338 1348892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t339_ok : t339.ok = true := Tree.ok_node (by decide +kernel) t338_ok rfl
noncomputable def t337 : Tree := .node t336 1348772250 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t339
theorem t337_ok : t337.ok = true := Tree.ok_node (by decide +kernel) t336_ok t339_ok
noncomputable def t341 : Tree := .node Tree.nil 1348952182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t341_ok : t341.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t342 : Tree := .node t341 1348952426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t342_ok : t342.ok = true := Tree.ok_node (by decide +kernel) t341_ok rfl
noncomputable def t344 : Tree := .node Tree.nil 1349011098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t344_ok : t344.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t343 : Tree := .node t342 1348952474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t344
theorem t343_ok : t343.ok = true := Tree.ok_node (by decide +kernel) t342_ok t344_ok
noncomputable def t340 : Tree := .node t337 1348896330 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t343
theorem t340_ok : t340.ok = true := Tree.ok_node (by decide +kernel) t337_ok t343_ok
noncomputable def t346 : Tree := .node Tree.nil 1349016138 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t346_ok : t346.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t347 : Tree := .node t346 1349065242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t347_ok : t347.ok = true := Tree.ok_node (by decide +kernel) t346_ok rfl
noncomputable def t349 : Tree := .node Tree.nil 1349703194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) Tree.nil
theorem t349_ok : t349.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t348 : Tree := .node t347 1349678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1))))) [] (.loop 30) t349
theorem t348_ok : t348.ok = true := Tree.ok_node (by decide +kernel) t347_ok t349_ok
noncomputable def t351 : Tree := .node Tree.nil 1349755290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t351_ok : t351.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t352 : Tree := .node t351 1349759130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t352_ok : t352.ok = true := Tree.ok_node (by decide +kernel) t351_ok rfl
noncomputable def t354 : Tree := .node Tree.nil 1349912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t354_ok : t354.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t353 : Tree := .node t352 1349911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t354
theorem t353_ok : t353.ok = true := Tree.ok_node (by decide +kernel) t352_ok t354_ok
noncomputable def t350 : Tree := .node t348 1349738906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t353
theorem t350_ok : t350.ok = true := Tree.ok_node (by decide +kernel) t348_ok t353_ok
noncomputable def t345 : Tree := .node t340 1349014170 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t350
theorem t345_ok : t345.ok = true := Tree.ok_node (by decide +kernel) t340_ok t350_ok
noncomputable def t356 : Tree := .node Tree.nil 1349914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t356_ok : t356.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t357 : Tree := .node t356 1349915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t357_ok : t357.ok = true := Tree.ok_node (by decide +kernel) t356_ok rfl
noncomputable def t359 : Tree := .node Tree.nil 1349916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t359_ok : t359.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t360 : Tree := .node t359 1349916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t360_ok : t360.ok = true := Tree.ok_node (by decide +kernel) t359_ok rfl
noncomputable def t358 : Tree := .node t357 1349916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t360
theorem t358_ok : t358.ok = true := Tree.ok_node (by decide +kernel) t357_ok t360_ok
noncomputable def t362 : Tree := .node Tree.nil 1349917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t362_ok : t362.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t363 : Tree := .node t362 1351644698 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t363_ok : t363.ok = true := Tree.ok_node (by decide +kernel) t362_ok rfl
noncomputable def t365 : Tree := .node Tree.nil 1351719450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t365_ok : t365.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t364 : Tree := .node t363 1351707162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) t365
theorem t364_ok : t364.ok = true := Tree.ok_node (by decide +kernel) t363_ok t365_ok
noncomputable def t361 : Tree := .node t358 1349917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t364
theorem t361_ok : t361.ok = true := Tree.ok_node (by decide +kernel) t358_ok t364_ok
noncomputable def t367 : Tree := .node Tree.nil 1351721370 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t367_ok : t367.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t368 : Tree := .node t367 1358993946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t368_ok : t368.ok = true := Tree.ok_node (by decide +kernel) t367_ok rfl
noncomputable def t370 : Tree := .node Tree.nil 1359387162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t370_ok : t370.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t369 : Tree := .node t368 1359190554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2))))))) [] (.loop 30) t370
theorem t369_ok : t369.ok = true := Tree.ok_node (by decide +kernel) t368_ok t370_ok
noncomputable def t372 : Tree := .node Tree.nil 1359571482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t372_ok : t372.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t373 : Tree := .node t372 1359583770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t373_ok : t373.ok = true := Tree.ok_node (by decide +kernel) t372_ok rfl
noncomputable def t375 : Tree := .node Tree.nil 1359585642 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t375_ok : t375.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t374 : Tree := .node t373 1359585398 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.loop 30) t375
theorem t374_ok : t374.ok = true := Tree.ok_node (by decide +kernel) t373_ok t375_ok
noncomputable def t371 : Tree := .node t369 1359460890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) t374
theorem t371_ok : t371.ok = true := Tree.ok_node (by decide +kernel) t369_ok t374_ok
noncomputable def t366 : Tree := .node t361 1351721322 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t371
theorem t366_ok : t366.ok = true := Tree.ok_node (by decide +kernel) t361_ok t371_ok
noncomputable def t355 : Tree := .node t345 1349912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t366
theorem t355_ok : t355.ok = true := Tree.ok_node (by decide +kernel) t345_ok t366_ok
noncomputable def t377 : Tree := .node Tree.nil 1360112154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t377_ok : t377.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t378 : Tree := .node t377 1360161306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t378_ok : t378.ok = true := Tree.ok_node (by decide +kernel) t377_ok rfl
noncomputable def t380 : Tree := .node Tree.nil 1360452122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t380_ok : t380.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t381 : Tree := .node t380 1360484890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t381_ok : t381.ok = true := Tree.ok_node (by decide +kernel) t380_ok rfl
noncomputable def t379 : Tree := .node t378 1360173594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) t381
theorem t379_ok : t379.ok = true := Tree.ok_node (by decide +kernel) t378_ok t381_ok
noncomputable def t383 : Tree := .node Tree.nil 1360648730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t383_ok : t383.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t384 : Tree := .node t383 1360665114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t384_ok : t384.ok = true := Tree.ok_node (by decide +kernel) t383_ok rfl
noncomputable def t386 : Tree := .node Tree.nil 1360692378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t386_ok : t386.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t385 : Tree := .node t384 1360677402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t386
theorem t385_ok : t385.ok = true := Tree.ok_node (by decide +kernel) t384_ok t386_ok
noncomputable def t382 : Tree := .node t379 1360488986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1))))))) [] (.loop 30) t385
theorem t382_ok : t382.ok = true := Tree.ok_node (by decide +kernel) t379_ok t385_ok
noncomputable def t388 : Tree := .node Tree.nil 1360692810 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t388_ok : t388.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t389 : Tree := .node t388 1360845338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.ref 0))))] 0) Tree.nil
theorem t389_ok : t389.ok = true := Tree.ok_node (by decide +kernel) t388_ok rfl
noncomputable def t391 : Tree := .node Tree.nil 1360894490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t391_ok : t391.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t390 : Tree := .node t389 1360849434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1)))))) [] (.loop 30) t391
theorem t390_ok : t390.ok = true := Tree.ok_node (by decide +kernel) t389_ok t391_ok
noncomputable def t393 : Tree := .node Tree.nil 1360896362 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t393_ok : t393.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t394 : Tree := .node t393 1360896410 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t394_ok : t394.ok = true := Tree.ok_node (by decide +kernel) t393_ok rfl
noncomputable def t396 : Tree := .node Tree.nil 1361353242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t396_ok : t396.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t395 : Tree := .node t394 1361340954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) t396
theorem t395_ok : t395.ok = true := Tree.ok_node (by decide +kernel) t394_ok t396_ok
noncomputable def t392 : Tree := .node t390 1360896118 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t395
theorem t392_ok : t392.ok = true := Tree.ok_node (by decide +kernel) t390_ok t395_ok
noncomputable def t387 : Tree := .node t382 1360692522 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t392
theorem t387_ok : t387.ok = true := Tree.ok_node (by decide +kernel) t382_ok t392_ok
noncomputable def t398 : Tree := .node Tree.nil 1361648154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t398_ok : t398.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t399 : Tree := .node t398 1363257882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t399_ok : t399.ok = true := Tree.ok_node (by decide +kernel) t398_ok rfl
noncomputable def t401 : Tree := .node Tree.nil 1363319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t401_ok : t401.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t402 : Tree := .node t401 1363634714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t402_ok : t402.ok = true := Tree.ok_node (by decide +kernel) t401_ok rfl
noncomputable def t400 : Tree := .node t399 1363307034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))) [] (.loop 30) t402
theorem t400_ok : t400.ok = true := Tree.ok_node (by decide +kernel) t399_ok t402_ok
noncomputable def t404 : Tree := .node Tree.nil 1364830746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t404_ok : t404.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t405 : Tree := .node t404 1364879898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t405_ok : t405.ok = true := Tree.ok_node (by decide +kernel) t404_ok rfl
noncomputable def t407 : Tree := .node Tree.nil 1364893814 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t407_ok : t407.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t406 : Tree := .node t405 1364892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t407
theorem t406_ok : t406.ok = true := Tree.ok_node (by decide +kernel) t405_ok t407_ok
noncomputable def t403 : Tree := .node t400 1364634138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) t406
theorem t403_ok : t403.ok = true := Tree.ok_node (by decide +kernel) t400_ok t406_ok
noncomputable def t409 : Tree := .node Tree.nil 1364894106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t409_ok : t409.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t410 : Tree := .node t409 1365518874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.lam (.var 0))))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.lam (.var 0))))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.lam (.var 0))))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.lam (.var 0))))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) Tree.nil
theorem t410_ok : t410.ok = true := Tree.ok_node (by decide +kernel) t409_ok rfl
noncomputable def t412 : Tree := .node Tree.nil 1365666330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t412_ok : t412.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t411 : Tree := .node t410 1365617178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) t412
theorem t411_ok : t411.ok = true := Tree.ok_node (by decide +kernel) t410_ok t412_ok
noncomputable def t414 : Tree := .node Tree.nil 1365680246 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t414_ok : t414.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t415 : Tree := .node t414 1365680490 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t415_ok : t415.ok = true := Tree.ok_node (by decide +kernel) t414_ok rfl
noncomputable def t417 : Tree := .node Tree.nil 1365838362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t417_ok : t417.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t416 : Tree := .node t415 1365680538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t417
theorem t416_ok : t416.ok = true := Tree.ok_node (by decide +kernel) t415_ok t417_ok
noncomputable def t413 : Tree := .node t411 1365678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t416
theorem t413_ok : t413.ok = true := Tree.ok_node (by decide +kernel) t411_ok t416_ok
noncomputable def t408 : Tree := .node t403 1364894058 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t413
theorem t408_ok : t408.ok = true := Tree.ok_node (by decide +kernel) t403_ok t413_ok
noncomputable def t397 : Tree := .node t387 1361478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t408
theorem t397_ok : t397.ok = true := Tree.ok_node (by decide +kernel) t387_ok t408_ok
noncomputable def t376 : Tree := .node t355 1359585690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) t397
theorem t376_ok : t376.ok = true := Tree.ok_node (by decide +kernel) t355_ok t397_ok
noncomputable def t419 : Tree := .node Tree.nil 1365875226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t419_ok : t419.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t420 : Tree := .node t419 1365876854 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t420_ok : t420.ok = true := Tree.ok_node (by decide +kernel) t419_ok rfl
noncomputable def t422 : Tree := .node Tree.nil 1365877146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t422_ok : t422.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t423 : Tree := .node t422 1365901806 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.loop 30) Tree.nil
theorem t423_ok : t423.ok = true := Tree.ok_node (by decide +kernel) t422_ok rfl
noncomputable def t421 : Tree := .node t420 1365877098 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) t423
theorem t421_ok : t421.ok = true := Tree.ok_node (by decide +kernel) t420_ok t423_ok
noncomputable def t425 : Tree := .node Tree.nil 1365902966 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t425_ok : t425.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t426 : Tree := .node t425 1365905562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t426_ok : t426.ok = true := Tree.ok_node (by decide +kernel) t425_ok rfl
noncomputable def t428 : Tree := .node Tree.nil 1365906858 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t428_ok : t428.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t427 : Tree := .node t426 1365905882 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t428
theorem t427_ok : t427.ok = true := Tree.ok_node (by decide +kernel) t426_ok t428_ok
noncomputable def t424 : Tree := .node t421 1365902810 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) t427
theorem t424_ok : t424.ok = true := Tree.ok_node (by decide +kernel) t421_ok t427_ok
noncomputable def t430 : Tree := .node Tree.nil 1365907098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t430_ok : t430.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t431 : Tree := .node t430 1365907818 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t431_ok : t431.ok = true := Tree.ok_node (by decide +kernel) t430_ok rfl
noncomputable def t433 : Tree := .node Tree.nil 1368418842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t433_ok : t433.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t432 : Tree := .node t431 1365907866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t433
theorem t432_ok : t432.ok = true := Tree.ok_node (by decide +kernel) t431_ok t433_ok
noncomputable def t435 : Tree := .node Tree.nil 1368445082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t435_ok : t435.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t436 : Tree := .node t435 1368513050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t436_ok : t436.ok = true := Tree.ok_node (by decide +kernel) t435_ok rfl
noncomputable def t438 : Tree := .node Tree.nil 1368812058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t438_ok : t438.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t437 : Tree := .node t436 1368762906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t438
theorem t437_ok : t437.ok = true := Tree.ok_node (by decide +kernel) t436_ok t438_ok
noncomputable def t434 : Tree := .node t432 1368431130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t437
theorem t434_ok : t434.ok = true := Tree.ok_node (by decide +kernel) t432_ok t437_ok
noncomputable def t429 : Tree := .node t424 1365907050 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) t434
theorem t429_ok : t429.ok = true := Tree.ok_node (by decide +kernel) t424_ok t434_ok
noncomputable def t440 : Tree := .node Tree.nil 1368825974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t440_ok : t440.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t441 : Tree := .node t440 1368826218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t441_ok : t441.ok = true := Tree.ok_node (by decide +kernel) t440_ok rfl
noncomputable def t443 : Tree := .node Tree.nil 1368984090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t443_ok : t443.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t444 : Tree := .node t443 1369008666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t444_ok : t444.ok = true := Tree.ok_node (by decide +kernel) t443_ok rfl
noncomputable def t442 : Tree := .node t441 1368826266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) t444
theorem t442_ok : t442.ok = true := Tree.ok_node (by decide +kernel) t441_ok t444_ok
noncomputable def t446 : Tree := .node Tree.nil 1369022582 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t446_ok : t446.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t447 : Tree := .node t446 1369022826 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t447_ok : t447.ok = true := Tree.ok_node (by decide +kernel) t446_ok rfl
noncomputable def t449 : Tree := .node Tree.nil 1369047534 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.loop 30) Tree.nil
theorem t449_ok : t449.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t448 : Tree := .node t447 1369022874 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t449
theorem t448_ok : t448.ok = true := Tree.ok_node (by decide +kernel) t447_ok t449_ok
noncomputable def t445 : Tree := .node t442 1369020954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t448
theorem t445_ok : t445.ok = true := Tree.ok_node (by decide +kernel) t442_ok t448_ok
noncomputable def t451 : Tree := .node Tree.nil 1369048694 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t451_ok : t451.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t452 : Tree := .node t451 1369051290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t452_ok : t452.ok = true := Tree.ok_node (by decide +kernel) t451_ok rfl
noncomputable def t454 : Tree := .node Tree.nil 1369052586 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t454_ok : t454.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t453 : Tree := .node t452 1369051610 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) t454
theorem t453_ok : t453.ok = true := Tree.ok_node (by decide +kernel) t452_ok t454_ok
noncomputable def t456 : Tree := .node Tree.nil 1369052826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t456_ok : t456.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t457 : Tree := .node t456 1369053546 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t457_ok : t457.ok = true := Tree.ok_node (by decide +kernel) t456_ok rfl
noncomputable def t459 : Tree := .node Tree.nil 1369460342 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t459_ok : t459.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t458 : Tree := .node t457 1369053594 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t459
theorem t458_ok : t458.ok = true := Tree.ok_node (by decide +kernel) t457_ok t459_ok
noncomputable def t455 : Tree := .node t453 1369052778 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t458
theorem t455_ok : t455.ok = true := Tree.ok_node (by decide +kernel) t453_ok t458_ok
noncomputable def t450 : Tree := .node t445 1369048538 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) t455
theorem t450_ok : t450.ok = true := Tree.ok_node (by decide +kernel) t445_ok t455_ok
noncomputable def t439 : Tree := .node t429 1368824346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t450
theorem t439_ok : t439.ok = true := Tree.ok_node (by decide +kernel) t429_ok t450_ok
noncomputable def t461 : Tree := .node Tree.nil 1369469558 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t461_ok : t461.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t462 : Tree := .node t461 1369505946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t462_ok : t462.ok = true := Tree.ok_node (by decide +kernel) t461_ok rfl
noncomputable def t464 : Tree := .node Tree.nil 1369507482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t464_ok : t464.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t465 : Tree := .node t464 1369507770 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t465_ok : t465.ok = true := Tree.ok_node (by decide +kernel) t464_ok rfl
noncomputable def t463 : Tree := .node t462 1369506714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t465
theorem t463_ok : t463.ok = true := Tree.ok_node (by decide +kernel) t462_ok t465_ok
noncomputable def t467 : Tree := .node Tree.nil 1369508250 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t467_ok : t467.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t468 : Tree := .node t467 1369510554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t468_ok : t468.ok = true := Tree.ok_node (by decide +kernel) t467_ok rfl
noncomputable def t470 : Tree := .node Tree.nil 1369511770 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t470_ok : t470.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t469 : Tree := .node t468 1369511642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t470
theorem t469_ok : t469.ok = true := Tree.ok_node (by decide +kernel) t468_ok t470_ok
noncomputable def t466 : Tree := .node t463 1369508202 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t469
theorem t466_ok : t466.ok = true := Tree.ok_node (by decide +kernel) t463_ok t469_ok
noncomputable def t472 : Tree := .node Tree.nil 1369512410 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t472_ok : t472.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t473 : Tree := .node t472 1369513178 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t473_ok : t473.ok = true := Tree.ok_node (by decide +kernel) t472_ok rfl
noncomputable def t475 : Tree := .node Tree.nil 1369513370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t475_ok : t475.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t474 : Tree := .node t473 1369513194 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t475
theorem t474_ok : t474.ok = true := Tree.ok_node (by decide +kernel) t473_ok t475_ok
noncomputable def t477 : Tree := .node Tree.nil 1369522602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t477_ok : t477.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t478 : Tree := .node t477 1369522794 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t478_ok : t478.ok = true := Tree.ok_node (by decide +kernel) t477_ok rfl
noncomputable def t480 : Tree := .node Tree.nil 1369524074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t480_ok : t480.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t479 : Tree := .node t478 1369522842 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t480
theorem t479_ok : t479.ok = true := Tree.ok_node (by decide +kernel) t478_ok t480_ok
noncomputable def t476 : Tree := .node t474 1369515162 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t479
theorem t476_ok : t476.ok = true := Tree.ok_node (by decide +kernel) t474_ok t479_ok
noncomputable def t471 : Tree := .node t466 1369511786 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t476
theorem t471_ok : t471.ok = true := Tree.ok_node (by decide +kernel) t466_ok t476_ok
noncomputable def t482 : Tree := .node Tree.nil 1369528746 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t482_ok : t482.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t483 : Tree := .node t482 1369528938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t483_ok : t483.ok = true := Tree.ok_node (by decide +kernel) t482_ok rfl
noncomputable def t485 : Tree := .node Tree.nil 1369531434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t485_ok : t485.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t484 : Tree := .node t483 1369528986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t485
theorem t484_ok : t484.ok = true := Tree.ok_node (by decide +kernel) t483_ok t485_ok
noncomputable def t487 : Tree := .node Tree.nil 1369532010 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t487_ok : t487.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t488 : Tree := .node t487 1369532058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t488_ok : t488.ok = true := Tree.ok_node (by decide +kernel) t487_ok rfl
noncomputable def t490 : Tree := .node Tree.nil 1369532778 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t490_ok : t490.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t489 : Tree := .node t488 1369532682 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t490
theorem t489_ok : t489.ok = true := Tree.ok_node (by decide +kernel) t488_ok t490_ok
noncomputable def t486 : Tree := .node t484 1369531818 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t489
theorem t486_ok : t486.ok = true := Tree.ok_node (by decide +kernel) t484_ok t489_ok
noncomputable def t492 : Tree := .node Tree.nil 1369542762 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t492_ok : t492.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t493 : Tree := .node t492 1369542810 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t493_ok : t493.ok = true := Tree.ok_node (by decide +kernel) t492_ok rfl
noncomputable def t495 : Tree := .node Tree.nil 1369544106 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t495_ok : t495.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t494 : Tree := .node t493 1369543130 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t495
theorem t494_ok : t494.ok = true := Tree.ok_node (by decide +kernel) t493_ok t495_ok
noncomputable def t497 : Tree := .node Tree.nil 1369544346 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t497_ok : t497.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t498 : Tree := .node t497 1369544970 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t498_ok : t498.ok = true := Tree.ok_node (by decide +kernel) t497_ok rfl
noncomputable def t500 : Tree := .node Tree.nil 1369545114 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t500_ok : t500.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t499 : Tree := .node t498 1369545066 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t500
theorem t499_ok : t499.ok = true := Tree.ok_node (by decide +kernel) t498_ok t500_ok
noncomputable def t496 : Tree := .node t494 1369544298 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t499
theorem t496_ok : t496.ok = true := Tree.ok_node (by decide +kernel) t494_ok t499_ok
noncomputable def t491 : Tree := .node t486 1369532826 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t496
theorem t491_ok : t491.ok = true := Tree.ok_node (by decide +kernel) t486_ok t496_ok
noncomputable def t481 : Tree := .node t471 1369527978 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t491
theorem t481_ok : t481.ok = true := Tree.ok_node (by decide +kernel) t471_ok t491_ok
noncomputable def t460 : Tree := .node t439 1369461686 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t481
theorem t460_ok : t460.ok = true := Tree.ok_node (by decide +kernel) t439_ok t481_ok
noncomputable def t418 : Tree := .node t376 1365862938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t460
theorem t418_ok : t418.ok = true := Tree.ok_node (by decide +kernel) t376_ok t460_ok
noncomputable def t502 : Tree := .node Tree.nil 1380215322 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t502_ok : t502.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t503 : Tree := .node t502 1380227610 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t503_ok : t503.ok = true := Tree.ok_node (by decide +kernel) t502_ok rfl
noncomputable def t505 : Tree := .node Tree.nil 1380522522 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t505_ok : t505.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t506 : Tree := .node t505 1410996762 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t506_ok : t506.ok = true := Tree.ok_node (by decide +kernel) t505_ok rfl
noncomputable def t504 : Tree := .node t503 1380353178 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t506
theorem t504_ok : t504.ok = true := Tree.ok_node (by decide +kernel) t503_ok t506_ok
noncomputable def t508 : Tree := .node Tree.nil 2687464986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 1) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t508_ok : t508.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t509 : Tree := .node t508 2688151066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t509_ok : t509.ok = true := Tree.ok_node (by decide +kernel) t508_ok rfl
noncomputable def t511 : Tree := .node Tree.nil 2693166618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t511_ok : t511.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t510 : Tree := .node t509 2692986394 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.lam (.app (.var 1) (.var 1)))))))) [] (.loop 30) t511
theorem t510_ok : t510.ok = true := Tree.ok_node (by decide +kernel) t509_ok t511_ok
noncomputable def t507 : Tree := .node t504 2685999642 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 1)))))) [] (.loop 30) t510
theorem t507_ok : t507.ok = true := Tree.ok_node (by decide +kernel) t504_ok t510_ok
noncomputable def t513 : Tree := .node Tree.nil 2693584410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))))) [0, 0, 0, 0, 0] (.loop 30) Tree.nil
theorem t513_ok : t513.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t514 : Tree := .node t513 2693619830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t514_ok : t514.ok = true := Tree.ok_node (by decide +kernel) t513_ok rfl
noncomputable def t516 : Tree := .node Tree.nil 2693620122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t516_ok : t516.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t515 : Tree := .node t514 2693620074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t516
theorem t515_ok : t515.ok = true := Tree.ok_node (by decide +kernel) t514_ok t516_ok
noncomputable def t518 : Tree := .node Tree.nil 2695059994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) Tree.nil
theorem t518_ok : t518.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t519 : Tree := .node t518 2695812634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) Tree.nil
theorem t519_ok : t519.ok = true := Tree.ok_node (by decide +kernel) t518_ok rfl
noncomputable def t521 : Tree := .node Tree.nil 2696132122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t521_ok : t521.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t520 : Tree := .node t519 2695813658 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1))))))) [0, 0, 0, 1, 0, 0, 1] (.loop 30) t521
theorem t520_ok : t520.ok = true := Tree.ok_node (by decide +kernel) t519_ok t521_ok
noncomputable def t517 : Tree := .node t515 2693756442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) t520
theorem t517_ok : t517.ok = true := Tree.ok_node (by decide +kernel) t515_ok t520_ok
noncomputable def t512 : Tree := .node t507 2693486106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))))) [0, 0, 0, 0, 0] (.loop 30) t517
theorem t512_ok : t512.ok = true := Tree.ok_node (by decide +kernel) t507_ok t517_ok
noncomputable def t523 : Tree := .node Tree.nil 2696534554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1)))))) [0, 0, 0, 1, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t523_ok : t523.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t524 : Tree := .node t523 2696574490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t524_ok : t524.ok = true := Tree.ok_node (by decide +kernel) t523_ok rfl
noncomputable def t526 : Tree := .node Tree.nil 2696624666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t526_ok : t526.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t527 : Tree := .node t526 2696634486 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t527_ok : t527.ok = true := Tree.ok_node (by decide +kernel) t526_ok rfl
noncomputable def t525 : Tree := .node t524 2696623642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t527
theorem t525_ok : t525.ok = true := Tree.ok_node (by decide +kernel) t524_ok t527_ok
noncomputable def t529 : Tree := .node Tree.nil 2696634778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t529_ok : t529.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t530 : Tree := .node t529 2697516570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.app (.var 0) (.var 0)))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t530_ok : t530.ok = true := Tree.ok_node (by decide +kernel) t529_ok rfl
noncomputable def t532 : Tree := .node Tree.nil 2697704986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t532_ok : t532.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t531 : Tree := .node t530 2697568666 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) t532
theorem t531_ok : t531.ok = true := Tree.ok_node (by decide +kernel) t530_ok t532_ok
noncomputable def t528 : Tree := .node t525 2696634730 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) t531
theorem t528_ok : t528.ok = true := Tree.ok_node (by decide +kernel) t525_ok t531_ok
noncomputable def t534 : Tree := .node Tree.nil 2697885210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t534_ok : t534.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t535 : Tree := .node t534 2697889354 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t535_ok : t535.ok = true := Tree.ok_node (by decide +kernel) t534_ok rfl
noncomputable def t537 : Tree := .node Tree.nil 2698032282 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t537_ok : t537.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t536 : Tree := .node t535 2698028698 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t537
theorem t536_ok : t536.ok = true := Tree.ok_node (by decide +kernel) t535_ok t537_ok
noncomputable def t539 : Tree := .node Tree.nil 2699341978 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 0))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t539_ok : t539.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t540 : Tree := .node t539 2699418138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t540_ok : t540.ok = true := Tree.ok_node (by decide +kernel) t539_ok rfl
noncomputable def t542 : Tree := .node Tree.nil 2699518070 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t542_ok : t542.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t541 : Tree := .node t540 2699458074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1))))) [] (.loop 30) t542
theorem t541_ok : t541.ok = true := Tree.ok_node (by decide +kernel) t540_ok t542_ok
noncomputable def t538 : Tree := .node t536 2698582554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 0))))) [] (.loop 30) t541
theorem t538_ok : t538.ok = true := Tree.ok_node (by decide +kernel) t536_ok t541_ok
noncomputable def t533 : Tree := .node t528 2697792666 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t538
theorem t533_ok : t533.ok = true := Tree.ok_node (by decide +kernel) t528_ok t538_ok
noncomputable def t522 : Tree := .node t512 2696312346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0)))))) [] (.loop 30) t533
theorem t522_ok : t522.ok = true := Tree.ok_node (by decide +kernel) t512_ok t533_ok
noncomputable def t544 : Tree := .node Tree.nil 2699518362 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t544_ok : t544.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t545 : Tree := .node t544 2699631130 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t545_ok : t545.ok = true := Tree.ok_node (by decide +kernel) t544_ok rfl
noncomputable def t547 : Tree := .node Tree.nil 2699824758 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t547_ok : t547.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t548 : Tree := .node t547 2699829658 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t548_ok : t548.ok = true := Tree.ok_node (by decide +kernel) t547_ok rfl
noncomputable def t546 : Tree := .node t545 2699824054 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t548
theorem t546_ok : t546.ok = true := Tree.ok_node (by decide +kernel) t545_ok t548_ok
noncomputable def t550 : Tree := .node Tree.nil 2710661658 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 1)))) [] (.spine 1 30) Tree.nil
theorem t550_ok : t550.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t551 : Tree := .node t550 2710673946 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 1)))) [] (.spine 1 30) Tree.nil
theorem t551_ok : t551.ok = true := Tree.ok_node (by decide +kernel) t550_ok rfl
noncomputable def t553 : Tree := .node Tree.nil 2710675866 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t553_ok : t553.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t552 : Tree := .node t551 2710675818 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t553
theorem t552_ok : t552.ok = true := Tree.ok_node (by decide +kernel) t551_ok t553_ok
noncomputable def t549 : Tree := .node t546 2710599194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 1)))) [] (.loop 30) t552
theorem t549_ok : t549.ok = true := Tree.ok_node (by decide +kernel) t546_ok t552_ok
noncomputable def t555 : Tree := .node Tree.nil 2718407194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3))))))) [] (.loop 30) Tree.nil
theorem t555_ok : t555.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t556 : Tree := .node t555 2718800410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t556_ok : t556.ok = true := Tree.ok_node (by decide +kernel) t555_ok rfl
noncomputable def t558 : Tree := .node Tree.nil 2719574554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t558_ok : t558.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t557 : Tree := .node t556 2718865946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1))))))) [] (.loop 30) t558
theorem t557_ok : t557.ok = true := Tree.ok_node (by decide +kernel) t556_ok t558_ok
noncomputable def t560 : Tree := .node Tree.nil 2719588470 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.loop 30) Tree.nil
theorem t560_ok : t560.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t561 : Tree := .node t560 2719588714 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0, 0] (.spine 2 30) Tree.nil
theorem t561_ok : t561.ok = true := Tree.ok_node (by decide +kernel) t560_ok rfl
noncomputable def t563 : Tree := .node Tree.nil 2720225818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t563_ok : t563.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t562 : Tree := .node t561 2719588762 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0] (.spine 1 30) t563
theorem t562_ok : t562.ok = true := Tree.ok_node (by decide +kernel) t561_ok t563_ok
noncomputable def t559 : Tree := .node t557 2719586842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) t562
theorem t559_ok : t559.ok = true := Tree.ok_node (by decide +kernel) t557_ok t562_ok
noncomputable def t554 : Tree := .node t549 2718013978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1)))))))) [] (.loop 30) t559
theorem t554_ok : t554.ok = true := Tree.ok_node (by decide +kernel) t549_ok t559_ok
noncomputable def t565 : Tree := .node Tree.nil 2720246298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))))) [] (.loop 30) Tree.nil
theorem t565_ok : t565.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t566 : Tree := .node t565 2720324122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.lam (.var 0))))))), (1, (.lam (.app (.app (.ref 1) (.var 0)) (.lam (.var 0)))))] [] 0) Tree.nil
theorem t566_ok : t566.ok = true := Tree.ok_node (by decide +kernel) t565_ok rfl
noncomputable def t568 : Tree := .node Tree.nil 2720373274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t568_ok : t568.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t569 : Tree := .node t568 2720426522 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t569_ok : t569.ok = true := Tree.ok_node (by decide +kernel) t568_ok rfl
noncomputable def t567 : Tree := .node t566 2720328218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.lam (.var 0))))))) [] (.loop 30) t569
theorem t567_ok : t567.ok = true := Tree.ok_node (by decide +kernel) t566_ok t569_ok
noncomputable def t571 : Tree := .node Tree.nil 2720639514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (2, (.lam (.app (.var 0) (.ref 1)))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 2))), (0, (.app (.ref 2) (.ref 2))), (0, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (3, (.lam (.ref 1))), (4, (.app (.ref 1) (.ref 3))), (0, (.app (.ref 1) (.ref 4))), (3, (.lam (.ref 4))), (4, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 4) (.ref 4)))] [(4, 1)] 0) Tree.nil
theorem t571_ok : t571.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t572 : Tree := .node t571 2720979482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t572_ok : t572.ok = true := Tree.ok_node (by decide +kernel) t571_ok rfl
noncomputable def t574 : Tree := .node Tree.nil 2721356314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t574_ok : t574.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t573 : Tree := .node t572 2721212954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))))) [] (.loop 30) t574
theorem t573_ok : t573.ok = true := Tree.ok_node (by decide +kernel) t572_ok t574_ok
noncomputable def t570 : Tree := .node t567 2720438810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1))))))) [] (.loop 30) t573
theorem t570_ok : t570.ok = true := Tree.ok_node (by decide +kernel) t567_ok t573_ok
noncomputable def t576 : Tree := .node Tree.nil 2721384666 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t576_ok : t576.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t577 : Tree := .node t576 2721384682 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t577_ok : t577.ok = true := Tree.ok_node (by decide +kernel) t576_ok rfl
noncomputable def t579 : Tree := .node Tree.nil 2721385066 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t579_ok : t579.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t578 : Tree := .node t577 2721384858 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t579
theorem t578_ok : t578.ok = true := Tree.ok_node (by decide +kernel) t577_ok t579_ok
noncomputable def t581 : Tree := .node Tree.nil 2721454618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t581_ok : t581.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t582 : Tree := .node t581 2721481882 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t582_ok : t582.ok = true := Tree.ok_node (by decide +kernel) t581_ok rfl
noncomputable def t584 : Tree := .node Tree.nil 2721716762 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t584_ok : t584.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t583 : Tree := .node t582 2721700378 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))))) [] (.loop 30) t584
theorem t583_ok : t583.ok = true := Tree.ok_node (by decide +kernel) t582_ok t584_ok
noncomputable def t580 : Tree := .node t578 2721385626 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t583
theorem t580_ok : t580.ok = true := Tree.ok_node (by decide +kernel) t578_ok t583_ok
noncomputable def t575 : Tree := .node t570 2721370266 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t580
theorem t575_ok : t575.ok = true := Tree.ok_node (by decide +kernel) t570_ok t580_ok
noncomputable def t564 : Tree := .node t554 2720229914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t575
theorem t564_ok : t564.ok = true := Tree.ok_node (by decide +kernel) t554_ok t575_ok
noncomputable def t543 : Tree := .node t522 2699518314 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t564
theorem t543_ok : t543.ok = true := Tree.ok_node (by decide +kernel) t522_ok t564_ok
noncomputable def t586 : Tree := .node Tree.nil 2722683418 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.lam (.var 0))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t586_ok : t586.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t587 : Tree := .node t586 2722687514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t587_ok : t587.ok = true := Tree.ok_node (by decide +kernel) t586_ok rfl
noncomputable def t589 : Tree := .node Tree.nil 2722929178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t589_ok : t589.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t590 : Tree := .node t589 2722943130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t590_ok : t590.ok = true := Tree.ok_node (by decide +kernel) t589_ok rfl
noncomputable def t588 : Tree := .node t587 2722732570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0))))) [] (.loop 30) t590
theorem t588_ok : t588.ok = true := Tree.ok_node (by decide +kernel) t587_ok t590_ok
noncomputable def t592 : Tree := .node Tree.nil 2722957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t592_ok : t592.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t593 : Tree := .node t592 2722957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t593_ok : t593.ok = true := Tree.ok_node (by decide +kernel) t592_ok rfl
noncomputable def t595 : Tree := .node Tree.nil 2724502042 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t595_ok : t595.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t594 : Tree := .node t593 2724489754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))))) [] (.loop 30) t595
theorem t594_ok : t594.ok = true := Tree.ok_node (by decide +kernel) t593_ok t595_ok
noncomputable def t591 : Tree := .node t588 2722957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t594
theorem t591_ok : t591.ok = true := Tree.ok_node (by decide +kernel) t588_ok t594_ok
noncomputable def t597 : Tree := .node Tree.nil 2724796954 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t597_ok : t597.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t598 : Tree := .node t597 2726717978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t598_ok : t598.ok = true := Tree.ok_node (by decide +kernel) t597_ok rfl
noncomputable def t600 : Tree := .node Tree.nil 2727647770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.lam (.var 0)))))), (1, (.app (.lam (.ref 1)) (.lam (.var 0))))] [] 0) Tree.nil
theorem t600_ok : t600.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t599 : Tree := .node t598 2726730266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1))))))) [] (.loop 30) t600
theorem t599_ok : t599.ok = true := Tree.ok_node (by decide +kernel) t598_ok t600_ok
noncomputable def t602 : Tree := .node Tree.nil 2728008218 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.lam (.ref 1)))), (1, (.lam (.app (.lam (.app (.var 0) (.var 0))) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.lam (.ref 1)) (.lam (.lam (.ref 1)))))] [] 0) Tree.nil
theorem t602_ok : t602.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t603 : Tree := .node t602 2728035482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) Tree.nil
theorem t603_ok : t603.ok = true := Tree.ok_node (by decide +kernel) t602_ok rfl
noncomputable def t605 : Tree := .node Tree.nil 2731692186 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t605_ok : t605.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t604 : Tree := .node t603 2731678234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.app (.var 0) (.var 0))))) [] (.loop 30) t605
theorem t604_ok : t604.ok = true := Tree.ok_node (by decide +kernel) t603_ok t605_ok
noncomputable def t601 : Tree := .node t599 2727661722 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t604
theorem t601_ok : t601.ok = true := Tree.ok_node (by decide +kernel) t599_ok t604_ok
noncomputable def t596 : Tree := .node t591 2724627610 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t601
theorem t596_ok : t596.ok = true := Tree.ok_node (by decide +kernel) t591_ok t601_ok
noncomputable def t607 : Tree := .node Tree.nil 2731806326 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) Tree.nil
theorem t607_ok : t607.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t608 : Tree := .node t607 2731811226 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t608_ok : t608.ok = true := Tree.ok_node (by decide +kernel) t607_ok rfl
noncomputable def t610 : Tree := .node Tree.nil 2736888346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t610_ok : t610.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t611 : Tree := .node t610 2736890218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t611_ok : t611.ok = true := Tree.ok_node (by decide +kernel) t610_ok rfl
noncomputable def t609 : Tree := .node t608 2736803994 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.lam (.var 0))))) (.var 0)))) [] (.loop 30) t611
theorem t609_ok : t609.ok = true := Tree.ok_node (by decide +kernel) t608_ok t611_ok
noncomputable def t613 : Tree := .node Tree.nil 2736941594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.lam (.var 1))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t613_ok : t613.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t614 : Tree := .node t613 2737000602 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t614_ok : t614.ok = true := Tree.ok_node (by decide +kernel) t613_ok rfl
noncomputable def t616 : Tree := .node Tree.nil 2737111670 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t616_ok : t616.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t615 : Tree := .node t614 2737084954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t616
theorem t615_ok : t615.ok = true := Tree.ok_node (by decide +kernel) t614_ok t616_ok
noncomputable def t612 : Tree := .node t609 2736902298 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t615
theorem t612_ok : t612.ok = true := Tree.ok_node (by decide +kernel) t609_ok t615_ok
noncomputable def t618 : Tree := .node Tree.nil 2737113498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t618_ok : t618.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t619 : Tree := .node t618 2737113706 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t619_ok : t619.ok = true := Tree.ok_node (by decide +kernel) t618_ok rfl
noncomputable def t621 : Tree := .node Tree.nil 2737210522 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t621_ok : t621.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t620 : Tree := .node t619 2737114266 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t621
theorem t620_ok : t620.ok = true := Tree.ok_node (by decide +kernel) t619_ok t621_ok
noncomputable def t623 : Tree := .node Tree.nil 2737983642 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t623_ok : t623.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t624 : Tree := .node t623 2738097078 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 2 30) Tree.nil
theorem t624_ok : t624.ok = true := Tree.ok_node (by decide +kernel) t623_ok rfl
noncomputable def t626 : Tree := .node Tree.nil 2738102682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t626_ok : t626.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t625 : Tree := .node t624 2738097782 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t626
theorem t625_ok : t625.ok = true := Tree.ok_node (by decide +kernel) t624_ok t626_ok
noncomputable def t622 : Tree := .node t620 2737393818 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t625
theorem t622_ok : t622.ok = true := Tree.ok_node (by decide +kernel) t620_ok t625_ok
noncomputable def t617 : Tree := .node t612 2737113322 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t622
theorem t617_ok : t617.ok = true := Tree.ok_node (by decide +kernel) t612_ok t622_ok
noncomputable def t606 : Tree := .node t596 2731805622 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t617
theorem t606_ok : t606.ok = true := Tree.ok_node (by decide +kernel) t596_ok t617_ok
noncomputable def t628 : Tree := .node Tree.nil 2738917238 (.app (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t628_ok : t628.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t629 : Tree := .node t628 2738925270 (.app (.lam (.lam (.app (.var 1) (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t629_ok : t629.ok = true := Tree.ok_node (by decide +kernel) t628_ok rfl
noncomputable def t631 : Tree := .node Tree.nil 2738926518 (.app (.lam (.lam (.app (.var 1) (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t631_ok : t631.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t632 : Tree := .node t631 2738927222 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t632_ok : t632.ok = true := Tree.ok_node (by decide +kernel) t631_ok rfl
noncomputable def t630 : Tree := .node t629 2738925274 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t632
theorem t630_ok : t630.ok = true := Tree.ok_node (by decide +kernel) t629_ok t632_ok
noncomputable def t634 : Tree := .node Tree.nil 2738928246 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t634_ok : t634.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t635 : Tree := .node t634 2738928438 (.app (.lam (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t635_ok : t635.ok = true := Tree.ok_node (by decide +kernel) t634_ok rfl
noncomputable def t637 : Tree := .node Tree.nil 2738932662 (.app (.lam (.lam (.app (.app (.var 1) (.app (.var 1) (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t637_ok : t637.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t636 : Tree := .node t635 2738928442 (.app (.lam (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t637
theorem t636_ok : t636.ok = true := Tree.ok_node (by decide +kernel) t635_ok t637_ok
noncomputable def t633 : Tree := .node t630 2738928090 (.app (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t636
theorem t633_ok : t633.ok = true := Tree.ok_node (by decide +kernel) t630_ok t636_ok
noncomputable def t639 : Tree := .node Tree.nil 2738939354 (.app (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t639_ok : t639.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t640 : Tree := .node t639 2738939510 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t640_ok : t640.ok = true := Tree.ok_node (by decide +kernel) t639_ok rfl
noncomputable def t642 : Tree := .node Tree.nil 2739013530 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 3)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t642_ok : t642.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t641 : Tree := .node t640 2739011994 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 1))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t642
theorem t641_ok : t641.ok = true := Tree.ok_node (by decide +kernel) t640_ok t642_ok
noncomputable def t644 : Tree := .node Tree.nil 2739015322 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t644_ok : t644.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t645 : Tree := .node t644 2739018090 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t645_ok : t645.ok = true := Tree.ok_node (by decide +kernel) t644_ok rfl
noncomputable def t647 : Tree := .node Tree.nil 2739021210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t647_ok : t647.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t646 : Tree := .node t645 2739018138 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t647
theorem t646_ok : t646.ok = true := Tree.ok_node (by decide +kernel) t645_ok t647_ok
noncomputable def t643 : Tree := .node t641 2739015066 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t646
theorem t643_ok : t643.ok = true := Tree.ok_node (by decide +kernel) t641_ok t646_ok
noncomputable def t638 : Tree := .node t633 2738933366 (.app (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t643
theorem t638_ok : t638.ok = true := Tree.ok_node (by decide +kernel) t633_ok t643_ok
noncomputable def t649 : Tree := .node Tree.nil 2739023578 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t649_ok : t649.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t650 : Tree := .node t649 2739026394 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t650_ok : t650.ok = true := Tree.ok_node (by decide +kernel) t649_ok rfl
noncomputable def t652 : Tree := .node Tree.nil 2739030634 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t652_ok : t652.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t651 : Tree := .node t650 2739030426 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t652
theorem t651_ok : t651.ok = true := Tree.ok_node (by decide +kernel) t650_ok t652_ok
noncomputable def t654 : Tree := .node Tree.nil 2739037338 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t654_ok : t654.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t655 : Tree := .node t654 2739045994 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t655_ok : t655.ok = true := Tree.ok_node (by decide +kernel) t654_ok rfl
noncomputable def t657 : Tree := .node Tree.nil 2739085722 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t657_ok : t657.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t656 : Tree := .node t655 2739046042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t657
theorem t656_ok : t656.ok = true := Tree.ok_node (by decide +kernel) t655_ok t657_ok
noncomputable def t653 : Tree := .node t651 2739031194 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t656
theorem t653_ok : t653.ok = true := Tree.ok_node (by decide +kernel) t651_ok t656_ok
noncomputable def t659 : Tree := .node Tree.nil 2760436250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t659_ok : t659.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t660 : Tree := .node t659 2760481306 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t660_ok : t660.ok = true := Tree.ok_node (by decide +kernel) t659_ok rfl
noncomputable def t662 : Tree := .node Tree.nil 2760677914 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t662_ok : t662.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t661 : Tree := .node t660 2760534554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.lam (.ref 1)))), (2, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 2)] 0) t662
theorem t661_ok : t661.ok = true := Tree.ok_node (by decide +kernel) t660_ok t662_ok
noncomputable def t664 : Tree := .node Tree.nil 2760706458 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t664_ok : t664.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t665 : Tree := .node t664 2760706666 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t665_ok : t665.ok = true := Tree.ok_node (by decide +kernel) t664_ok rfl
noncomputable def t667 : Tree := .node Tree.nil 2832257178 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t667_ok : t667.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t666 : Tree := .node t665 2760707226 (.app (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t667
theorem t666_ok : t666.ok = true := Tree.ok_node (by decide +kernel) t665_ok t667_ok
noncomputable def t663 : Tree := .node t661 2760691866 (.app (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t666
theorem t663_ok : t663.ok = true := Tree.ok_node (by decide +kernel) t661_ok t666_ok
noncomputable def t658 : Tree := .node t653 2760432154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.var 0))) [0] (.sreg 1 [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) t663
theorem t658_ok : t658.ok = true := Tree.ok_node (by decide +kernel) t653_ok t663_ok
noncomputable def t648 : Tree := .node t638 2739021466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t658
theorem t648_ok : t648.ok = true := Tree.ok_node (by decide +kernel) t638_ok t658_ok
noncomputable def t627 : Tree := .node t606 2738103450 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t648
theorem t627_ok : t627.ok = true := Tree.ok_node (by decide +kernel) t606_ok t648_ok
noncomputable def t585 : Tree := .node t543 2721744026 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t627
theorem t585_ok : t585.ok = true := Tree.ok_node (by decide +kernel) t543_ok t627_ok
noncomputable def t501 : Tree := .node t418 1369709082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t585
theorem t501_ok : t501.ok = true := Tree.ok_node (by decide +kernel) t418_ok t585_ok
noncomputable def t334 : Tree := .node t167 1348313206 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0] (.rcyc [0, 0, 1] []) t501
theorem t334_ok : t334.ok = true := Tree.ok_node (by decide +kernel) t167_ok t501_ok
noncomputable def table : Tree := t334
theorem table_ok : table.ok = true := t334_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound31
