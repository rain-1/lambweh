import BLC.Reg
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
noncomputable def t0 : Tree := .node Tree.nil 334362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t0_ok : t0.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2 : Tree := .node Tree.nil 5335578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t2_ok : t2.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1 : Tree := .node t0 5273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t2
theorem t1_ok : t1.ok = true := Tree.ok_node (by decide +kernel) t0_ok t2_ok
noncomputable def t4 : Tree := .node Tree.nil 5349738 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t4_ok : t4.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t6 : Tree := .node Tree.nil 5839386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t6_ok : t6.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t5 : Tree := .node t4 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t6
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) t4_ok t6_ok
noncomputable def t3 : Tree := .node t1 5347866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t5
theorem t3_ok : t3.ok = true := Tree.ok_node (by decide +kernel) t1_ok t5_ok
noncomputable def t8 : Tree := .node Tree.nil 10721818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t8_ok : t8.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t10 : Tree := .node Tree.nil 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t9 : Tree := .node t8 12130842 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 1)) [] (.loop 30) t10
theorem t9_ok : t9.ok = true := Tree.ok_node (by decide +kernel) t8_ok t10_ok
noncomputable def t12 : Tree := .node Tree.nil 21343770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 2) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t13 : Tree := .node t12 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok rfl
noncomputable def t11 : Tree := .node t9 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t13
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t9_ok t13_ok
noncomputable def t7 : Tree := .node t3 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t11
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t3_ok t11_ok
noncomputable def t15 : Tree := .node Tree.nil 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t16 : Tree := .node t15 24713754 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 2)) [] (.loop 30) t17
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) t15_ok t17_ok
noncomputable def t19 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t20 : Tree := .node t19 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) t19_ok rfl
noncomputable def t18 : Tree := .node t16 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t20
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) t16_ok t20_ok
noncomputable def t22 : Tree := .node Tree.nil 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t24 : Tree := .node Tree.nil 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t23 : Tree := .node t22 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t24
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t22_ok t24_ok
noncomputable def t26 : Tree := .node Tree.nil 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) Tree.nil
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t27 : Tree := .node t26 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) t26_ok rfl
noncomputable def t25 : Tree := .node t23 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t27
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) t23_ok t27_ok
noncomputable def t21 : Tree := .node t18 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t25
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t18_ok t25_ok
noncomputable def t14 : Tree := .node t7 21469722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [] (.loop 30) t21
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) t7_ok t21_ok
noncomputable def t29 : Tree := .node Tree.nil 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t31 : Tree := .node Tree.nil 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t30 : Tree := .node t29 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t31
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) t29_ok t31_ok
noncomputable def t33 : Tree := .node Tree.nil 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t34 : Tree := .node t33 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t33_ok rfl
noncomputable def t32 : Tree := .node t30 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t34
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t30_ok t34_ok
noncomputable def t36 : Tree := .node Tree.nil 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t38 : Tree := .node Tree.nil 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t37 : Tree := .node t36 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t38
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) t36_ok t38_ok
noncomputable def t40 : Tree := .node Tree.nil 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t41 : Tree := .node t40 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) t40_ok rfl
noncomputable def t39 : Tree := .node t37 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t41
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) t37_ok t41_ok
noncomputable def t35 : Tree := .node t32 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t39
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) t32_ok t39_ok
noncomputable def t43 : Tree := .node Tree.nil 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t45 : Tree := .node Tree.nil 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t44 : Tree := .node t43 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t45
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok t45_ok
noncomputable def t47 : Tree := .node Tree.nil 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t48 : Tree := .node t47 85577882 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) t47_ok rfl
noncomputable def t46 : Tree := .node t44 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t48
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) t44_ok t48_ok
noncomputable def t50 : Tree := .node Tree.nil 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t52 : Tree := .node Tree.nil 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t51 : Tree := .node t50 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t52
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) t50_ok t52_ok
noncomputable def t54 : Tree := .node Tree.nil 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t55 : Tree := .node t54 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) t54_ok rfl
noncomputable def t53 : Tree := .node t51 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t55
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) t51_ok t55_ok
noncomputable def t49 : Tree := .node t46 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t53
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) t46_ok t53_ok
noncomputable def t42 : Tree := .node t35 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t49
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t35_ok t49_ok
noncomputable def t28 : Tree := .node t14 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t42
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) t14_ok t42_ok
noncomputable def t57 : Tree := .node Tree.nil 90774042 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t59 : Tree := .node Tree.nil 93415962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t58 : Tree := .node t57 93353498 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t59
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) t57_ok t59_ok
noncomputable def t61 : Tree := .node Tree.nil 93430122 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t63 : Tree := .node Tree.nil 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) Tree.nil
theorem t63_ok : t63.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t62 : Tree := .node t61 93430170 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t63
theorem t62_ok : t62.ok = true := Tree.ok_node (by decide +kernel) t61_ok t63_ok
noncomputable def t60 : Tree := .node t58 93428250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) t62
theorem t60_ok : t60.ok = true := Tree.ok_node (by decide +kernel) t58_ok t62_ok
noncomputable def t65 : Tree := .node Tree.nil 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t67 : Tree := .node Tree.nil 168739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) Tree.nil
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t66 : Tree := .node t65 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t67
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) t65_ok t67_ok
noncomputable def t69 : Tree := .node Tree.nil 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t70 : Tree := .node t69 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) t69_ok rfl
noncomputable def t68 : Tree := .node t66 168739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t70
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) t66_ok t70_ok
noncomputable def t64 : Tree := .node t60 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t68
theorem t64_ok : t64.ok = true := Tree.ok_node (by decide +kernel) t60_ok t68_ok
noncomputable def t72 : Tree := .node Tree.nil 170612250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) Tree.nil
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t74 : Tree := .node Tree.nil 170710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t73 : Tree := .node t72 170613274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) t74
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) t72_ok t74_ok
noncomputable def t76 : Tree := .node Tree.nil 170736154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t77 : Tree := .node t76 170738390 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) Tree.nil
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) t76_ok rfl
noncomputable def t75 : Tree := .node t73 170735130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t77
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) t73_ok t77_ok
noncomputable def t79 : Tree := .node Tree.nil 170745974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) Tree.nil
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t81 : Tree := .node Tree.nil 170746266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t80 : Tree := .node t79 170746218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) t81
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) t79_ok t81_ok
noncomputable def t83 : Tree := .node Tree.nil 170813978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t84 : Tree := .node t83 170826266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) t83_ok rfl
noncomputable def t82 : Tree := .node t80 170760730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) t84
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) t80_ok t84_ok
noncomputable def t78 : Tree := .node t75 170738586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t82
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) t75_ok t82_ok
noncomputable def t71 : Tree := .node t64 170112538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) t78
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) t64_ok t78_ok
noncomputable def t86 : Tree := .node Tree.nil 171103770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t88 : Tree := .node Tree.nil 171131802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t87 : Tree := .node t86 171131606 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t88
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) t86_ok t88_ok
noncomputable def t90 : Tree := .node Tree.nil 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t91 : Tree := .node t90 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) t90_ok rfl
noncomputable def t89 : Tree := .node t87 171153946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) t91
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t87_ok t91_ok
noncomputable def t93 : Tree := .node Tree.nil 171191126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t95 : Tree := .node Tree.nil 171191510 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t94 : Tree := .node t93 171191130 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t95
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) t93_ok t95_ok
noncomputable def t97 : Tree := .node Tree.nil 171191610 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t98 : Tree := .node t97 171191706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) t97_ok rfl
noncomputable def t96 : Tree := .node t94 171191606 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t98
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) t94_ok t98_ok
noncomputable def t92 : Tree := .node t89 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t96
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) t89_ok t96_ok
noncomputable def t100 : Tree := .node Tree.nil 171191962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node Tree.nil 171193242 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t101 : Tree := .node t100 171193046 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) t102
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) t100_ok t102_ok
noncomputable def t104 : Tree := .node Tree.nil 171194778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t105 : Tree := .node t104 171534874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) t104_ok rfl
noncomputable def t103 : Tree := .node t101 171194730 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t105
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) t101_ok t105_ok
noncomputable def t107 : Tree := .node Tree.nil 171548790 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) Tree.nil
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t109 : Tree := .node Tree.nil 171549082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) Tree.nil
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t108 : Tree := .node t107 171549034 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) t109
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) t107_ok t109_ok
noncomputable def t111 : Tree := .node Tree.nil 186882586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t112 : Tree := .node t111 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) t111_ok rfl
noncomputable def t110 : Tree := .node t108 186832410 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) t112
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) t108_ok t112_ok
noncomputable def t106 : Tree := .node t103 171547162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) t110
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) t103_ok t110_ok
noncomputable def t99 : Tree := .node t92 171191914 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t106
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) t92_ok t106_ok
noncomputable def t85 : Tree := .node t71 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t99
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) t71_ok t99_ok
noncomputable def t56 : Tree := .node t28 87628314 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 2))) [] (.loop 30) t85
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) t28_ok t85_ok
noncomputable def t114 : Tree := .node Tree.nil 337079834 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 2) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] [1]) Tree.nil
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t116 : Tree := .node Tree.nil 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t115 : Tree := .node t114 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t116
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) t114_ok t116_ok
noncomputable def t118 : Tree := .node Tree.nil 337540634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 2))))) [] (.loop 30) Tree.nil
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t120 : Tree := .node Tree.nil 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t119 : Tree := .node t118 339286554 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 2)))) [] (.loop 30) t120
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) t118_ok t120_ok
noncomputable def t117 : Tree := .node t115 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t119
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) t115_ok t119_ok
noncomputable def t122 : Tree := .node Tree.nil 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t122_ok : t122.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t124 : Tree := .node Tree.nil 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t124_ok : t124.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t123 : Tree := .node t122 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) t124
theorem t123_ok : t123.ok = true := Tree.ok_node (by decide +kernel) t122_ok t124_ok
noncomputable def t126 : Tree := .node Tree.nil 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t126_ok : t126.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t127 : Tree := .node t126 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t127_ok : t127.ok = true := Tree.ok_node (by decide +kernel) t126_ok rfl
noncomputable def t125 : Tree := .node t123 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t127
theorem t125_ok : t125.ok = true := Tree.ok_node (by decide +kernel) t123_ok t127_ok
noncomputable def t121 : Tree := .node t117 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t125
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) t117_ok t125_ok
noncomputable def t129 : Tree := .node Tree.nil 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t129_ok : t129.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t131 : Tree := .node Tree.nil 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t131_ok : t131.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t130 : Tree := .node t129 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t131
theorem t130_ok : t130.ok = true := Tree.ok_node (by decide +kernel) t129_ok t131_ok
noncomputable def t133 : Tree := .node Tree.nil 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t133_ok : t133.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t134 : Tree := .node t133 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t134_ok : t134.ok = true := Tree.ok_node (by decide +kernel) t133_ok rfl
noncomputable def t132 : Tree := .node t130 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) t134
theorem t132_ok : t132.ok = true := Tree.ok_node (by decide +kernel) t130_ok t134_ok
noncomputable def t136 : Tree := .node Tree.nil 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t136_ok : t136.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t138 : Tree := .node Tree.nil 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.var 0)))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.var 0)))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) Tree.nil
theorem t138_ok : t138.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t137 : Tree := .node t136 341227034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 1, 1] [0]) t138
theorem t137_ok : t137.ok = true := Tree.ok_node (by decide +kernel) t136_ok t138_ok
noncomputable def t140 : Tree := .node Tree.nil 341472794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) Tree.nil
theorem t140_ok : t140.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t141 : Tree := .node t140 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t141_ok : t141.ok = true := Tree.ok_node (by decide +kernel) t140_ok rfl
noncomputable def t139 : Tree := .node t137 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t141
theorem t139_ok : t139.ok = true := Tree.ok_node (by decide +kernel) t137_ok t141_ok
noncomputable def t135 : Tree := .node t132 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) t139
theorem t135_ok : t135.ok = true := Tree.ok_node (by decide +kernel) t132_ok t139_ok
noncomputable def t128 : Tree := .node t121 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t135
theorem t128_ok : t128.ok = true := Tree.ok_node (by decide +kernel) t121_ok t135_ok
noncomputable def t143 : Tree := .node Tree.nil 341492634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t143_ok : t143.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t145 : Tree := .node Tree.nil 341678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t145_ok : t145.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t144 : Tree := .node t143 341628442 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 1))))) [0, 0] (.rcyc [1, 0, 0] [0]) t145
theorem t144_ok : t144.ok = true := Tree.ok_node (by decide +kernel) t143_ok t145_ok
noncomputable def t147 : Tree := .node Tree.nil 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t147_ok : t147.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t148 : Tree := .node t147 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t148_ok : t148.ok = true := Tree.ok_node (by decide +kernel) t147_ok rfl
noncomputable def t146 : Tree := .node t144 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t148
theorem t146_ok : t146.ok = true := Tree.ok_node (by decide +kernel) t144_ok t148_ok
noncomputable def t150 : Tree := .node Tree.nil 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t150_ok : t150.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t152 : Tree := .node Tree.nil 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t152_ok : t152.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t151 : Tree := .node t150 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t152
theorem t151_ok : t151.ok = true := Tree.ok_node (by decide +kernel) t150_ok t152_ok
noncomputable def t154 : Tree := .node Tree.nil 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t154_ok : t154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t155 : Tree := .node t154 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t155_ok : t155.ok = true := Tree.ok_node (by decide +kernel) t154_ok rfl
noncomputable def t153 : Tree := .node t151 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t155
theorem t153_ok : t153.ok = true := Tree.ok_node (by decide +kernel) t151_ok t155_ok
noncomputable def t149 : Tree := .node t146 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t153
theorem t149_ok : t149.ok = true := Tree.ok_node (by decide +kernel) t146_ok t153_ok
noncomputable def t157 : Tree := .node Tree.nil 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t157_ok : t157.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t159 : Tree := .node Tree.nil 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t159_ok : t159.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t158 : Tree := .node t157 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t159
theorem t158_ok : t158.ok = true := Tree.ok_node (by decide +kernel) t157_ok t159_ok
noncomputable def t161 : Tree := .node Tree.nil 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t161_ok : t161.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t162 : Tree := .node t161 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t162_ok : t162.ok = true := Tree.ok_node (by decide +kernel) t161_ok rfl
noncomputable def t160 : Tree := .node t158 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t162
theorem t160_ok : t160.ok = true := Tree.ok_node (by decide +kernel) t158_ok t162_ok
noncomputable def t164 : Tree := .node Tree.nil 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t164_ok : t164.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t166 : Tree := .node Tree.nil 343070234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t166_ok : t166.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t165 : Tree := .node t164 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t166
theorem t165_ok : t165.ok = true := Tree.ok_node (by decide +kernel) t164_ok t166_ok
noncomputable def t168 : Tree := .node Tree.nil 343098266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t168_ok : t168.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t169 : Tree := .node t168 343120410 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t169_ok : t169.ok = true := Tree.ok_node (by decide +kernel) t168_ok rfl
noncomputable def t167 : Tree := .node t165 343098070 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 1] (.loop 30) t169
theorem t167_ok : t167.ok = true := Tree.ok_node (by decide +kernel) t165_ok t169_ok
noncomputable def t163 : Tree := .node t160 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t167
theorem t163_ok : t163.ok = true := Tree.ok_node (by decide +kernel) t160_ok t167_ok
noncomputable def t156 : Tree := .node t149 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t163
theorem t156_ok : t156.ok = true := Tree.ok_node (by decide +kernel) t149_ok t163_ok
noncomputable def t142 : Tree := .node t128 341492438 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.rcyc [0, 1] [0]) t156
theorem t142_ok : t142.ok = true := Tree.ok_node (by decide +kernel) t128_ok t156_ok
noncomputable def t171 : Tree := .node Tree.nil 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t171_ok : t171.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t173 : Tree := .node Tree.nil 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t173_ok : t173.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t172 : Tree := .node t171 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) t173
theorem t172_ok : t172.ok = true := Tree.ok_node (by decide +kernel) t171_ok t173_ok
noncomputable def t175 : Tree := .node Tree.nil 345578010 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t175_ok : t175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t177 : Tree := .node Tree.nil 355015194 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t177_ok : t177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t176 : Tree := .node t175 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t177
theorem t176_ok : t176.ok = true := Tree.ok_node (by decide +kernel) t175_ok t177_ok
noncomputable def t174 : Tree := .node t172 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t176
theorem t174_ok : t174.ok = true := Tree.ok_node (by decide +kernel) t172_ok t176_ok
noncomputable def t179 : Tree := .node Tree.nil 373594650 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t179_ok : t179.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t181 : Tree := .node Tree.nil 373889562 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.var 0)) [] (.loop 30) Tree.nil
theorem t181_ok : t181.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t180 : Tree := .node t179 373720218 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t181
theorem t180_ok : t180.ok = true := Tree.ok_node (by decide +kernel) t179_ok t181_ok
noncomputable def t183 : Tree := .node Tree.nil 673412634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))), (0, (.lam (.app (.ref 0) (.lam (.app (.ref 0) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t183_ok : t183.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t184 : Tree := .node t183 673437210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t184_ok : t184.ok = true := Tree.ok_node (by decide +kernel) t183_ok rfl
noncomputable def t182 : Tree := .node t180 672733722 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) t184
theorem t182_ok : t182.ok = true := Tree.ok_node (by decide +kernel) t180_ok t184_ok
noncomputable def t178 : Tree := .node t174 373582362 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.var 0)) [] (.loop 30) t182
theorem t178_ok : t178.ok = true := Tree.ok_node (by decide +kernel) t174_ok t182_ok
noncomputable def t186 : Tree := .node Tree.nil 674455962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t186_ok : t186.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t188 : Tree := .node Tree.nil 674865562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t188_ok : t188.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t187 : Tree := .node t186 674472346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) t188
theorem t187_ok : t187.ok = true := Tree.ok_node (by decide +kernel) t186_ok t188_ok
noncomputable def t190 : Tree := .node Tree.nil 674957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t190_ok : t190.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t191 : Tree := .node t190 674957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t191_ok : t191.ok = true := Tree.ok_node (by decide +kernel) t190_ok rfl
noncomputable def t189 : Tree := .node t187 674869402 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t191
theorem t189_ok : t189.ok = true := Tree.ok_node (by decide +kernel) t187_ok t191_ok
noncomputable def t193 : Tree := .node Tree.nil 679582234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [] (.loop 30) Tree.nil
theorem t193_ok : t193.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t195 : Tree := .node Tree.nil 679729690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t195_ok : t195.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t194 : Tree := .node t193 679721498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) t195
theorem t194_ok : t194.ok = true := Tree.ok_node (by decide +kernel) t193_ok t195_ok
noncomputable def t197 : Tree := .node Tree.nil 680225306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) Tree.nil
theorem t197_ok : t197.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t198 : Tree := .node t197 680241690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t198_ok : t198.ok = true := Tree.ok_node (by decide +kernel) t197_ok rfl
noncomputable def t196 : Tree := .node t194 680221210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) t198
theorem t196_ok : t196.ok = true := Tree.ok_node (by decide +kernel) t194_ok t198_ok
noncomputable def t192 : Tree := .node t189 674957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t196
theorem t192_ok : t192.ok = true := Tree.ok_node (by decide +kernel) t189_ok t196_ok
noncomputable def t185 : Tree := .node t178 673609242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [] (.loop 30) t192
theorem t185_ok : t185.ok = true := Tree.ok_node (by decide +kernel) t178_ok t192_ok
noncomputable def t200 : Tree := .node Tree.nil 680323610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t200_ok : t200.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t202 : Tree := .node Tree.nil 680370294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.lam (.app (.var 1) (.var 1))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.ref 0)))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t202_ok : t202.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t201 : Tree := .node t200 680368666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [] (.loop 30) t202
theorem t201_ok : t201.ok = true := Tree.ok_node (by decide +kernel) t200_ok t202_ok
noncomputable def t204 : Tree := .node Tree.nil 680370586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t204_ok : t204.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t205 : Tree := .node t204 680421914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t205_ok : t205.ok = true := Tree.ok_node (by decide +kernel) t204_ok rfl
noncomputable def t203 : Tree := .node t201 680370538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t205
theorem t203_ok : t203.ok = true := Tree.ok_node (by decide +kernel) t201_ok t205_ok
noncomputable def t207 : Tree := .node Tree.nil 680435830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t207_ok : t207.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t209 : Tree := .node Tree.nil 680436122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t209_ok : t209.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t208 : Tree := .node t207 680436074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t209
theorem t208_ok : t208.ok = true := Tree.ok_node (by decide +kernel) t207_ok t209_ok
noncomputable def t211 : Tree := .node Tree.nil 681155098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t211_ok : t211.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t212 : Tree := .node t211 681156726 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) Tree.nil
theorem t212_ok : t212.ok = true := Tree.ok_node (by decide +kernel) t211_ok rfl
noncomputable def t210 : Tree := .node t208 681142810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [] (.loop 30) t212
theorem t210_ok : t210.ok = true := Tree.ok_node (by decide +kernel) t208_ok t212_ok
noncomputable def t206 : Tree := .node t203 680434202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t210
theorem t206_ok : t206.ok = true := Tree.ok_node (by decide +kernel) t203_ok t210_ok
noncomputable def t214 : Tree := .node Tree.nil 681157018 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) Tree.nil
theorem t214_ok : t214.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t216 : Tree := .node Tree.nil 681814554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t216_ok : t216.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t215 : Tree := .node t214 681798170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t216
theorem t215_ok : t215.ok = true := Tree.ok_node (by decide +kernel) t214_ok t216_ok
noncomputable def t218 : Tree := .node Tree.nil 682007066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t218_ok : t218.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t219 : Tree := .node t218 682008694 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0, 0] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 1) (.ref 3))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.ref 3) (.ref 3)))] [(3, 1)] 0) Tree.nil
theorem t219_ok : t219.ok = true := Tree.ok_node (by decide +kernel) t218_ok rfl
noncomputable def t217 : Tree := .node t215 681994778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [] (.loop 30) t219
theorem t217_ok : t217.ok = true := Tree.ok_node (by decide +kernel) t215_ok t219_ok
noncomputable def t221 : Tree := .node Tree.nil 682008986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.app (.ref 1) (.ref 3)) (.ref 1))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.app (.ref 3) (.ref 3)) (.ref 1)))] [(3, 1)] 0) Tree.nil
theorem t221_ok : t221.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t223 : Tree := .node Tree.nil 682781210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [] (.loop 30) Tree.nil
theorem t223_ok : t223.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t222 : Tree := .node t221 682207770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 4)] 0) t223
theorem t222_ok : t222.ok = true := Tree.ok_node (by decide +kernel) t221_ok t223_ok
noncomputable def t225 : Tree := .node Tree.nil 682938522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t225_ok : t225.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t226 : Tree := .node t225 682952922 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t226_ok : t226.ok = true := Tree.ok_node (by decide +kernel) t225_ok rfl
noncomputable def t224 : Tree := .node t222 682924570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) t226
theorem t224_ok : t224.ok = true := Tree.ok_node (by decide +kernel) t222_ok t226_ok
noncomputable def t220 : Tree := .node t217 682008938 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 2))), (3, (.lam (.ref 2))), (4, (.app (.ref 2) (.ref 3))), (0, (.app (.ref 2) (.ref 4))), (5, (.lam (.ref 1))), (6, (.app (.ref 1) (.ref 5))), (0, (.app (.app (.ref 1) (.ref 6)) (.ref 4))), (7, (.lam (.ref 6))), (8, (.app (.ref 6) (.ref 7))), (0, (.app (.app (.ref 6) (.ref 8)) (.ref 4))), (9, (.lam (.ref 8))), (10, (.app (.ref 8) (.ref 9))), (0, (.app (.app (.ref 8) (.ref 10)) (.ref 4))), (11, (.lam (.ref 10))), (12, (.app (.ref 10) (.ref 11))), (0, (.app (.app (.ref 10) (.ref 12)) (.ref 4))), (11, (.lam (.ref 12))), (12, (.app (.ref 12) (.ref 11))), (0, (.app (.app (.ref 12) (.ref 12)) (.ref 4)))] [(6, 1), (8, 1), (10, 1), (12, 1)] 0) t224
theorem t220_ok : t220.ok = true := Tree.ok_node (by decide +kernel) t217_ok t224_ok
noncomputable def t213 : Tree := .node t206 681156970 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) t220
theorem t213_ok : t213.ok = true := Tree.ok_node (by decide +kernel) t206_ok t220_ok
noncomputable def t199 : Tree := .node t185 680319514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t213
theorem t199_ok : t199.ok = true := Tree.ok_node (by decide +kernel) t185_ok t213_ok
noncomputable def t170 : Tree := .node t142 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t199
theorem t170_ok : t170.ok = true := Tree.ok_node (by decide +kernel) t142_ok t199_ok
noncomputable def t113 : Tree := .node t56 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t170
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) t56_ok t170_ok
noncomputable def t228 : Tree := .node Tree.nil 682953114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t228_ok : t228.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t230 : Tree := .node Tree.nil 682953882 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t230_ok : t230.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t229 : Tree := .node t228 682953322 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t230
theorem t229_ok : t229.ok = true := Tree.ok_node (by decide +kernel) t228_ok t230_ok
noncomputable def t232 : Tree := .node Tree.nil 684251674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t232_ok : t232.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t234 : Tree := .node Tree.nil 684300826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t234_ok : t234.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t233 : Tree := .node t232 684255770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 1 30) t234
theorem t233_ok : t233.ok = true := Tree.ok_node (by decide +kernel) t232_ok t234_ok
noncomputable def t231 : Tree := .node t229 684216474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t233
theorem t231_ok : t231.ok = true := Tree.ok_node (by decide +kernel) t229_ok t233_ok
noncomputable def t236 : Tree := .node Tree.nil 684302698 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t236_ok : t236.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t238 : Tree := .node Tree.nil 684354074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t238_ok : t238.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t237 : Tree := .node t236 684302746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t238
theorem t237_ok : t237.ok = true := Tree.ok_node (by decide +kernel) t236_ok t238_ok
noncomputable def t240 : Tree := .node Tree.nil 684497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t240_ok : t240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t241 : Tree := .node t240 684511386 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t241_ok : t241.ok = true := Tree.ok_node (by decide +kernel) t240_ok rfl
noncomputable def t239 : Tree := .node t237 684413082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t241
theorem t239_ok : t239.ok = true := Tree.ok_node (by decide +kernel) t237_ok t241_ok
noncomputable def t235 : Tree := .node t231 684302454 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t239
theorem t235_ok : t235.ok = true := Tree.ok_node (by decide +kernel) t231_ok t239_ok
noncomputable def t243 : Tree := .node Tree.nil 684525786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t243_ok : t243.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t245 : Tree := .node Tree.nil 684525978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t245_ok : t245.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t244 : Tree := .node t243 684525802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) t245
theorem t244_ok : t244.ok = true := Tree.ok_node (by decide +kernel) t243_ok t245_ok
noncomputable def t247 : Tree := .node Tree.nil 684526746 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t247_ok : t247.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t248 : Tree := .node t247 684753306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t248_ok : t248.ok = true := Tree.ok_node (by decide +kernel) t247_ok rfl
noncomputable def t246 : Tree := .node t244 684526186 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t248
theorem t246_ok : t246.ok = true := Tree.ok_node (by decide +kernel) t244_ok t248_ok
noncomputable def t250 : Tree := .node Tree.nil 684756634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t250_ok : t250.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t252 : Tree := .node Tree.nil 684759450 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t252_ok : t252.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t251 : Tree := .node t250 684759402 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t252
theorem t251_ok : t251.ok = true := Tree.ok_node (by decide +kernel) t250_ok t252_ok
noncomputable def t254 : Tree := .node Tree.nil 684762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t254_ok : t254.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t255 : Tree := .node t254 684762730 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t255_ok : t255.ok = true := Tree.ok_node (by decide +kernel) t254_ok rfl
noncomputable def t253 : Tree := .node t251 684761962 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t255
theorem t253_ok : t253.ok = true := Tree.ok_node (by decide +kernel) t251_ok t255_ok
noncomputable def t249 : Tree := .node t246 684756378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t253
theorem t249_ok : t249.ok = true := Tree.ok_node (by decide +kernel) t246_ok t253_ok
noncomputable def t242 : Tree := .node t235 684524150 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t249
theorem t242_ok : t242.ok = true := Tree.ok_node (by decide +kernel) t235_ok t249_ok
noncomputable def t257 : Tree := .node Tree.nil 684763562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t257_ok : t257.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t259 : Tree := .node Tree.nil 684766362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t259_ok : t259.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t258 : Tree := .node t257 684765802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t259
theorem t258_ok : t258.ok = true := Tree.ok_node (by decide +kernel) t257_ok t259_ok
noncomputable def t261 : Tree := .node Tree.nil 684771562 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t261_ok : t261.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t262 : Tree := .node t261 684771738 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t262_ok : t262.ok = true := Tree.ok_node (by decide +kernel) t261_ok rfl
noncomputable def t260 : Tree := .node t258 684771546 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t262
theorem t260_ok : t260.ok = true := Tree.ok_node (by decide +kernel) t258_ok t262_ok
noncomputable def t264 : Tree := .node Tree.nil 684772506 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t264_ok : t264.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t266 : Tree := .node Tree.nil 1342773786 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t266_ok : t266.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t265 : Tree := .node t264 1342692890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.lam (.app (.var 3) (.var 3))))))) [] (.loop 30) t266
theorem t265_ok : t265.ok = true := Tree.ok_node (by decide +kernel) t264_ok t266_ok
noncomputable def t268 : Tree := .node Tree.nil 1343732250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 0) (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t268_ok : t268.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t269 : Tree := .node t268 1343876634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.app (.var 2) (.var 2)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t269_ok : t269.ok = true := Tree.ok_node (by decide +kernel) t268_ok rfl
noncomputable def t267 : Tree := .node t265 1343335962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t269
theorem t267_ok : t267.ok = true := Tree.ok_node (by decide +kernel) t265_ok t269_ok
noncomputable def t263 : Tree := .node t260 684771946 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t267
theorem t263_ok : t263.ok = true := Tree.ok_node (by decide +kernel) t260_ok t267_ok
noncomputable def t271 : Tree := .node Tree.nil 1344201066 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t271_ok : t271.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t273 : Tree := .node Tree.nil 1345919514 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t273_ok : t273.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t272 : Tree := .node t271 1344201114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t273
theorem t272_ok : t272.ok = true := Tree.ok_node (by decide +kernel) t271_ok t273_ok
noncomputable def t275 : Tree := .node Tree.nil 1346877978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.lam (.app (.var 2) (.var 2))))))) [0] (.rcyc [0, 0, 1, 0] []) Tree.nil
theorem t275_ok : t275.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t276 : Tree := .node t275 1347319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t276_ok : t276.ok = true := Tree.ok_node (by decide +kernel) t275_ok rfl
noncomputable def t274 : Tree := .node t272 1346532890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.lam (.var 0))))))) [] (.loop 30) t276
theorem t274_ok : t274.ok = true := Tree.ok_node (by decide +kernel) t272_ok t276_ok
noncomputable def t278 : Tree := .node Tree.nil 1348065818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.app (.var 1) (.var 1)) (.var 0)))))) [0, 0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t278_ok : t278.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t280 : Tree := .node Tree.nil 1348311578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) Tree.nil
theorem t280_ok : t280.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t279 : Tree := .node t278 1348105754 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.app (.var 0) (.var 0)))))) [] (.loop 30) t280
theorem t279_ok : t279.ok = true := Tree.ok_node (by decide +kernel) t278_ok t280_ok
noncomputable def t282 : Tree := .node Tree.nil 1348313450 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 1] (.loop 30) Tree.nil
theorem t282_ok : t282.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t283 : Tree := .node t282 1348313498 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0, 0, 0, 0, 1] (.loop 30) Tree.nil
theorem t283_ok : t283.ok = true := Tree.ok_node (by decide +kernel) t282_ok rfl
noncomputable def t281 : Tree := .node t279 1348313206 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0, 0] (.rcyc [0, 0, 1] []) t283
theorem t281_ok : t281.ok = true := Tree.ok_node (by decide +kernel) t279_ok t283_ok
noncomputable def t277 : Tree := .node t274 1347906074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 0) (.app (.var 1) (.var 1))))))) [0] (.rcyc [0, 0, 1, 1] []) t281
theorem t277_ok : t277.ok = true := Tree.ok_node (by decide +kernel) t274_ok t281_ok
noncomputable def t270 : Tree := .node t263 1344200822 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) t277
theorem t270_ok : t270.ok = true := Tree.ok_node (by decide +kernel) t263_ok t277_ok
noncomputable def t256 : Tree := .node t242 684762778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t270
theorem t256_ok : t256.ok = true := Tree.ok_node (by decide +kernel) t242_ok t270_ok
noncomputable def t285 : Tree := .node Tree.nil 1348852250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.app (.var 1) (.var 1))) (.var 0))))) [0] (.rcyc [0, 0, 0, 1] []) Tree.nil
theorem t285_ok : t285.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t287 : Tree := .node Tree.nil 1348896330 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t287_ok : t287.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t286 : Tree := .node t285 1348892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.app (.var 1) (.var 1)) (.var 0)) (.var 0))))) [] (.loop 30) t287
theorem t286_ok : t286.ok = true := Tree.ok_node (by decide +kernel) t285_ok t287_ok
noncomputable def t289 : Tree := .node Tree.nil 1348952426 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t289_ok : t289.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t291 : Tree := .node Tree.nil 1349011098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t291_ok : t291.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t290 : Tree := .node t289 1348952474 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t291
theorem t290_ok : t290.ok = true := Tree.ok_node (by decide +kernel) t289_ok t291_ok
noncomputable def t288 : Tree := .node t286 1348952182 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t290
theorem t288_ok : t288.ok = true := Tree.ok_node (by decide +kernel) t286_ok t290_ok
noncomputable def t293 : Tree := .node Tree.nil 1349016138 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t293_ok : t293.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t295 : Tree := .node Tree.nil 1349678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1))))) [] (.loop 30) Tree.nil
theorem t295_ok : t295.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t294 : Tree := .node t293 1349065242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t295
theorem t294_ok : t294.ok = true := Tree.ok_node (by decide +kernel) t293_ok t295_ok
noncomputable def t297 : Tree := .node Tree.nil 1349738906 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t297_ok : t297.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t298 : Tree := .node t297 1349755290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t298_ok : t298.ok = true := Tree.ok_node (by decide +kernel) t297_ok rfl
noncomputable def t296 : Tree := .node t294 1349703194 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 1))))) [0] (.rcyc [0, 0, 0, 0, 0, 1] []) t298
theorem t296_ok : t296.ok = true := Tree.ok_node (by decide +kernel) t294_ok t298_ok
noncomputable def t292 : Tree := .node t288 1349014170 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t296
theorem t292_ok : t292.ok = true := Tree.ok_node (by decide +kernel) t288_ok t296_ok
noncomputable def t300 : Tree := .node Tree.nil 1349911022 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t300_ok : t300.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t302 : Tree := .node Tree.nil 1349912182 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t302_ok : t302.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t301 : Tree := .node t300 1349912026 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 0, 1] (.loop 30) t302
theorem t301_ok : t301.ok = true := Tree.ok_node (by decide +kernel) t300_ok t302_ok
noncomputable def t304 : Tree := .node Tree.nil 1349915098 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t304_ok : t304.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t305 : Tree := .node t304 1349916074 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t305_ok : t305.ok = true := Tree.ok_node (by decide +kernel) t304_ok rfl
noncomputable def t303 : Tree := .node t301 1349914778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t305
theorem t303_ok : t303.ok = true := Tree.ok_node (by decide +kernel) t301_ok t305_ok
noncomputable def t307 : Tree := .node Tree.nil 1349916314 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t307_ok : t307.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t309 : Tree := .node Tree.nil 1349917082 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t309_ok : t309.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t308 : Tree := .node t307 1349917034 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t309
theorem t308_ok : t308.ok = true := Tree.ok_node (by decide +kernel) t307_ok t309_ok
noncomputable def t311 : Tree := .node Tree.nil 1351707162 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t311_ok : t311.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t312 : Tree := .node t311 1351719450 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.var 0)))) [] (.spine 1 30) Tree.nil
theorem t312_ok : t312.ok = true := Tree.ok_node (by decide +kernel) t311_ok rfl
noncomputable def t310 : Tree := .node t308 1351644698 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.lam (.var 0)))) [] (.loop 30) t312
theorem t310_ok : t310.ok = true := Tree.ok_node (by decide +kernel) t308_ok t312_ok
noncomputable def t306 : Tree := .node t303 1349916266 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t310
theorem t306_ok : t306.ok = true := Tree.ok_node (by decide +kernel) t303_ok t310_ok
noncomputable def t299 : Tree := .node t292 1349759130 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t306
theorem t299_ok : t299.ok = true := Tree.ok_node (by decide +kernel) t292_ok t306_ok
noncomputable def t314 : Tree := .node Tree.nil 1351721370 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) Tree.nil
theorem t314_ok : t314.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t316 : Tree := .node Tree.nil 1359190554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2))))))) [] (.loop 30) Tree.nil
theorem t316_ok : t316.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t315 : Tree := .node t314 1358993946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0)))))))) [] (.loop 30) t316
theorem t315_ok : t315.ok = true := Tree.ok_node (by decide +kernel) t314_ok t316_ok
noncomputable def t318 : Tree := .node Tree.nil 1359460890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2))))))) [] (.loop 30) Tree.nil
theorem t318_ok : t318.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t319 : Tree := .node t318 1359571482 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t319_ok : t319.ok = true := Tree.ok_node (by decide +kernel) t318_ok rfl
noncomputable def t317 : Tree := .node t315 1359387162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t319
theorem t317_ok : t317.ok = true := Tree.ok_node (by decide +kernel) t315_ok t319_ok
noncomputable def t321 : Tree := .node Tree.nil 1359585398 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t321_ok : t321.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t323 : Tree := .node Tree.nil 1359585690 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.spine 1 30) Tree.nil
theorem t323_ok : t323.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t322 : Tree := .node t321 1359585642 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0, 0] (.spine 2 30) t323
theorem t322_ok : t322.ok = true := Tree.ok_node (by decide +kernel) t321_ok t323_ok
noncomputable def t325 : Tree := .node Tree.nil 1360161306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t325_ok : t325.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t326 : Tree := .node t325 1360173594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t326_ok : t326.ok = true := Tree.ok_node (by decide +kernel) t325_ok rfl
noncomputable def t324 : Tree := .node t322 1360112154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) t326
theorem t324_ok : t324.ok = true := Tree.ok_node (by decide +kernel) t322_ok t326_ok
noncomputable def t320 : Tree := .node t317 1359583770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) t324
theorem t320_ok : t320.ok = true := Tree.ok_node (by decide +kernel) t317_ok t324_ok
noncomputable def t328 : Tree := .node Tree.nil 1360484890 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t328_ok : t328.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t330 : Tree := .node Tree.nil 1360648730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t330_ok : t330.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t329 : Tree := .node t328 1360488986 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1))))))) [] (.loop 30) t330
theorem t329_ok : t329.ok = true := Tree.ok_node (by decide +kernel) t328_ok t330_ok
noncomputable def t332 : Tree := .node Tree.nil 1360677402 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t332_ok : t332.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t333 : Tree := .node t332 1360692378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t333_ok : t333.ok = true := Tree.ok_node (by decide +kernel) t332_ok rfl
noncomputable def t331 : Tree := .node t329 1360665114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t333
theorem t331_ok : t331.ok = true := Tree.ok_node (by decide +kernel) t329_ok t333_ok
noncomputable def t335 : Tree := .node Tree.nil 1360692810 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t335_ok : t335.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t337 : Tree := .node Tree.nil 1360849434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t337_ok : t337.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t336 : Tree := .node t335 1360845338 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.ref 0))))] 0) t337
theorem t336_ok : t336.ok = true := Tree.ok_node (by decide +kernel) t335_ok t337_ok
noncomputable def t339 : Tree := .node Tree.nil 1360896118 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t339_ok : t339.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t340 : Tree := .node t339 1360896362 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t340_ok : t340.ok = true := Tree.ok_node (by decide +kernel) t339_ok rfl
noncomputable def t338 : Tree := .node t336 1360894490 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t340
theorem t338_ok : t338.ok = true := Tree.ok_node (by decide +kernel) t336_ok t340_ok
noncomputable def t334 : Tree := .node t331 1360692522 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t338
theorem t334_ok : t334.ok = true := Tree.ok_node (by decide +kernel) t331_ok t338_ok
noncomputable def t327 : Tree := .node t320 1360452122 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.app (.ref 0) (.var 0)))))] 0) t334
theorem t327_ok : t327.ok = true := Tree.ok_node (by decide +kernel) t320_ok t334_ok
noncomputable def t313 : Tree := .node t299 1351721322 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t327
theorem t313_ok : t313.ok = true := Tree.ok_node (by decide +kernel) t299_ok t327_ok
noncomputable def t284 : Tree := .node t256 1348772250 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.loop 30) t313
theorem t284_ok : t284.ok = true := Tree.ok_node (by decide +kernel) t256_ok t313_ok
noncomputable def t342 : Tree := .node Tree.nil 1361340954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t342_ok : t342.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t344 : Tree := .node Tree.nil 1361478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t344_ok : t344.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t343 : Tree := .node t342 1361353242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0))))) [] (.loop 30) t344
theorem t343_ok : t343.ok = true := Tree.ok_node (by decide +kernel) t342_ok t344_ok
noncomputable def t346 : Tree := .node Tree.nil 1363257882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0)))))))) [] (.loop 30) Tree.nil
theorem t346_ok : t346.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t348 : Tree := .node Tree.nil 1363319322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t348_ok : t348.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t347 : Tree := .node t346 1363307034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))) [] (.loop 30) t348
theorem t347_ok : t347.ok = true := Tree.ok_node (by decide +kernel) t346_ok t348_ok
noncomputable def t345 : Tree := .node t343 1361648154 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.var 0))))) [] (.loop 30) t347
theorem t345_ok : t345.ok = true := Tree.ok_node (by decide +kernel) t343_ok t347_ok
noncomputable def t350 : Tree := .node Tree.nil 1364634138 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t350_ok : t350.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t352 : Tree := .node Tree.nil 1364879898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t352_ok : t352.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t351 : Tree := .node t350 1364830746 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t352
theorem t351_ok : t351.ok = true := Tree.ok_node (by decide +kernel) t350_ok t352_ok
noncomputable def t354 : Tree := .node Tree.nil 1364893814 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.loop 30) Tree.nil
theorem t354_ok : t354.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t355 : Tree := .node t354 1364894058 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t355_ok : t355.ok = true := Tree.ok_node (by decide +kernel) t354_ok rfl
noncomputable def t353 : Tree := .node t351 1364892186 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t355
theorem t353_ok : t353.ok = true := Tree.ok_node (by decide +kernel) t351_ok t355_ok
noncomputable def t349 : Tree := .node t345 1363634714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t353
theorem t349_ok : t349.ok = true := Tree.ok_node (by decide +kernel) t345_ok t353_ok
noncomputable def t357 : Tree := .node Tree.nil 1365518874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.lam (.var 0))))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.lam (.var 0))))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.lam (.var 0))))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.lam (.var 0))))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) Tree.nil
theorem t357_ok : t357.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t359 : Tree := .node Tree.nil 1365666330 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t359_ok : t359.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t358 : Tree := .node t357 1365617178 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))) [] (.loop 30) t359
theorem t358_ok : t358.ok = true := Tree.ok_node (by decide +kernel) t357_ok t359_ok
noncomputable def t361 : Tree := .node Tree.nil 1365680246 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t361_ok : t361.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t362 : Tree := .node t361 1365680490 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t362_ok : t362.ok = true := Tree.ok_node (by decide +kernel) t361_ok rfl
noncomputable def t360 : Tree := .node t358 1365678618 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t362
theorem t360_ok : t360.ok = true := Tree.ok_node (by decide +kernel) t358_ok t362_ok
noncomputable def t364 : Tree := .node Tree.nil 1365838362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t364_ok : t364.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t366 : Tree := .node Tree.nil 1365875226 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t366_ok : t366.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t365 : Tree := .node t364 1365862938 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t366
theorem t365_ok : t365.ok = true := Tree.ok_node (by decide +kernel) t364_ok t366_ok
noncomputable def t368 : Tree := .node Tree.nil 1365877098 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t368_ok : t368.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t369 : Tree := .node t368 1365877146 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t369_ok : t369.ok = true := Tree.ok_node (by decide +kernel) t368_ok rfl
noncomputable def t367 : Tree := .node t365 1365876854 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t369
theorem t367_ok : t367.ok = true := Tree.ok_node (by decide +kernel) t365_ok t369_ok
noncomputable def t363 : Tree := .node t360 1365680538 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t367
theorem t363_ok : t363.ok = true := Tree.ok_node (by decide +kernel) t360_ok t367_ok
noncomputable def t356 : Tree := .node t349 1364894106 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.spine 1 30) t363
theorem t356_ok : t356.ok = true := Tree.ok_node (by decide +kernel) t349_ok t363_ok
noncomputable def t371 : Tree := .node Tree.nil 1365902810 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 1] (.loop 30) Tree.nil
theorem t371_ok : t371.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t373 : Tree := .node Tree.nil 1365905562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t373_ok : t373.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t372 : Tree := .node t371 1365902966 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t373
theorem t372_ok : t372.ok = true := Tree.ok_node (by decide +kernel) t371_ok t373_ok
noncomputable def t375 : Tree := .node Tree.nil 1365906858 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 1 30) Tree.nil
theorem t375_ok : t375.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t376 : Tree := .node t375 1365907050 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t376_ok : t376.ok = true := Tree.ok_node (by decide +kernel) t375_ok rfl
noncomputable def t374 : Tree := .node t372 1365905882 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t376
theorem t374_ok : t374.ok = true := Tree.ok_node (by decide +kernel) t372_ok t376_ok
noncomputable def t378 : Tree := .node Tree.nil 1365907818 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t378_ok : t378.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t380 : Tree := .node Tree.nil 1368418842 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t380_ok : t380.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t379 : Tree := .node t378 1365907866 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 2 30) t380
theorem t379_ok : t379.ok = true := Tree.ok_node (by decide +kernel) t378_ok t380_ok
noncomputable def t382 : Tree := .node Tree.nil 1368445082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t382_ok : t382.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t383 : Tree := .node t382 1368513050 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t383_ok : t383.ok = true := Tree.ok_node (by decide +kernel) t382_ok rfl
noncomputable def t381 : Tree := .node t379 1368431130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) t383
theorem t381_ok : t381.ok = true := Tree.ok_node (by decide +kernel) t379_ok t383_ok
noncomputable def t377 : Tree := .node t374 1365907098 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t381
theorem t377_ok : t377.ok = true := Tree.ok_node (by decide +kernel) t374_ok t381_ok
noncomputable def t385 : Tree := .node Tree.nil 1368812058 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t385_ok : t385.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t387 : Tree := .node Tree.nil 1368825974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t387_ok : t387.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t386 : Tree := .node t385 1368824346 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t387
theorem t386_ok : t386.ok = true := Tree.ok_node (by decide +kernel) t385_ok t387_ok
noncomputable def t389 : Tree := .node Tree.nil 1368826266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t389_ok : t389.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t390 : Tree := .node t389 1368984090 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t390_ok : t390.ok = true := Tree.ok_node (by decide +kernel) t389_ok rfl
noncomputable def t388 : Tree := .node t386 1368826218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t390
theorem t388_ok : t388.ok = true := Tree.ok_node (by decide +kernel) t386_ok t390_ok
noncomputable def t392 : Tree := .node Tree.nil 1369020954 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t392_ok : t392.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t394 : Tree := .node Tree.nil 1369022826 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t394_ok : t394.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t393 : Tree := .node t392 1369022582 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t394
theorem t393_ok : t393.ok = true := Tree.ok_node (by decide +kernel) t392_ok t394_ok
noncomputable def t396 : Tree := .node Tree.nil 1369047534 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.loop 30) Tree.nil
theorem t396_ok : t396.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t397 : Tree := .node t396 1369048538 (.app (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t397_ok : t397.ok = true := Tree.ok_node (by decide +kernel) t396_ok rfl
noncomputable def t395 : Tree := .node t393 1369022874 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t397
theorem t395_ok : t395.ok = true := Tree.ok_node (by decide +kernel) t393_ok t397_ok
noncomputable def t391 : Tree := .node t388 1369008666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) t395
theorem t391_ok : t391.ok = true := Tree.ok_node (by decide +kernel) t388_ok t395_ok
noncomputable def t384 : Tree := .node t377 1368762906 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t391
theorem t384_ok : t384.ok = true := Tree.ok_node (by decide +kernel) t377_ok t391_ok
noncomputable def t370 : Tree := .node t356 1365901806 (.app (.lam (.lam (.lam (.app (.var 2) (.var 2))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.loop 30) t384
theorem t370_ok : t370.ok = true := Tree.ok_node (by decide +kernel) t356_ok t384_ok
noncomputable def t399 : Tree := .node Tree.nil 1369051290 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t399_ok : t399.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t401 : Tree := .node Tree.nil 1369052586 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0, 0] (.spine 4 30) Tree.nil
theorem t401_ok : t401.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t400 : Tree := .node t399 1369051610 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) t401
theorem t400_ok : t400.ok = true := Tree.ok_node (by decide +kernel) t399_ok t401_ok
noncomputable def t403 : Tree := .node Tree.nil 1369052826 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t403_ok : t403.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t404 : Tree := .node t403 1369053546 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 3 30) Tree.nil
theorem t404_ok : t404.ok = true := Tree.ok_node (by decide +kernel) t403_ok rfl
noncomputable def t402 : Tree := .node t400 1369052778 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t404
theorem t402_ok : t402.ok = true := Tree.ok_node (by decide +kernel) t400_ok t404_ok
noncomputable def t406 : Tree := .node Tree.nil 1369460342 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t406_ok : t406.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t408 : Tree := .node Tree.nil 1369469558 (.app (.lam (.lam (.app (.app (.var 1) (.lam (.var 2))) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t408_ok : t408.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t407 : Tree := .node t406 1369461686 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t408
theorem t407_ok : t407.ok = true := Tree.ok_node (by decide +kernel) t406_ok t408_ok
noncomputable def t410 : Tree := .node Tree.nil 1369506714 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t410_ok : t410.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t411 : Tree := .node t410 1369507482 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t411_ok : t411.ok = true := Tree.ok_node (by decide +kernel) t410_ok rfl
noncomputable def t409 : Tree := .node t407 1369505946 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.lam (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t411
theorem t409_ok : t409.ok = true := Tree.ok_node (by decide +kernel) t407_ok t411_ok
noncomputable def t405 : Tree := .node t402 1369053594 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t409
theorem t405_ok : t405.ok = true := Tree.ok_node (by decide +kernel) t402_ok t409_ok
noncomputable def t413 : Tree := .node Tree.nil 1369508202 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t413_ok : t413.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t415 : Tree := .node Tree.nil 1369510554 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t415_ok : t415.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t414 : Tree := .node t413 1369508250 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t415
theorem t414_ok : t414.ok = true := Tree.ok_node (by decide +kernel) t413_ok t415_ok
noncomputable def t417 : Tree := .node Tree.nil 1369511770 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t417_ok : t417.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t418 : Tree := .node t417 1369511786 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t418_ok : t418.ok = true := Tree.ok_node (by decide +kernel) t417_ok rfl
noncomputable def t416 : Tree := .node t414 1369511642 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t418
theorem t416_ok : t416.ok = true := Tree.ok_node (by decide +kernel) t414_ok t418_ok
noncomputable def t420 : Tree := .node Tree.nil 1369513178 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t420_ok : t420.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t422 : Tree := .node Tree.nil 1369513370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t422_ok : t422.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t421 : Tree := .node t420 1369513194 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t422
theorem t421_ok : t421.ok = true := Tree.ok_node (by decide +kernel) t420_ok t422_ok
noncomputable def t424 : Tree := .node Tree.nil 1369522602 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t424_ok : t424.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t425 : Tree := .node t424 1369522794 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t425_ok : t425.ok = true := Tree.ok_node (by decide +kernel) t424_ok rfl
noncomputable def t423 : Tree := .node t421 1369515162 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t425
theorem t423_ok : t423.ok = true := Tree.ok_node (by decide +kernel) t421_ok t425_ok
noncomputable def t419 : Tree := .node t416 1369512410 (.app (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t423
theorem t419_ok : t419.ok = true := Tree.ok_node (by decide +kernel) t416_ok t423_ok
noncomputable def t412 : Tree := .node t405 1369507770 (.app (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 2)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t419
theorem t412_ok : t412.ok = true := Tree.ok_node (by decide +kernel) t405_ok t419_ok
noncomputable def t427 : Tree := .node Tree.nil 1369524074 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t427_ok : t427.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t429 : Tree := .node Tree.nil 1369528746 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t429_ok : t429.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t428 : Tree := .node t427 1369527978 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t429
theorem t428_ok : t428.ok = true := Tree.ok_node (by decide +kernel) t427_ok t429_ok
noncomputable def t431 : Tree := .node Tree.nil 1369528986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t431_ok : t431.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t432 : Tree := .node t431 1369531434 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t432_ok : t432.ok = true := Tree.ok_node (by decide +kernel) t431_ok rfl
noncomputable def t430 : Tree := .node t428 1369528938 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t432
theorem t430_ok : t430.ok = true := Tree.ok_node (by decide +kernel) t428_ok t432_ok
noncomputable def t434 : Tree := .node Tree.nil 1369532010 (.app (.lam (.app (.var 0) (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t434_ok : t434.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t436 : Tree := .node Tree.nil 1369532682 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t436_ok : t436.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t435 : Tree := .node t434 1369532058 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t436
theorem t435_ok : t435.ok = true := Tree.ok_node (by decide +kernel) t434_ok t436_ok
noncomputable def t438 : Tree := .node Tree.nil 1369532826 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t438_ok : t438.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t439 : Tree := .node t438 1369542762 (.app (.lam (.app (.app (.var 0) (.lam (.lam (.app (.var 0) (.var 0))))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t439_ok : t439.ok = true := Tree.ok_node (by decide +kernel) t438_ok rfl
noncomputable def t437 : Tree := .node t435 1369532778 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t439
theorem t437_ok : t437.ok = true := Tree.ok_node (by decide +kernel) t435_ok t439_ok
noncomputable def t433 : Tree := .node t430 1369531818 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t437
theorem t433_ok : t433.ok = true := Tree.ok_node (by decide +kernel) t430_ok t437_ok
noncomputable def t441 : Tree := .node Tree.nil 1369543130 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t441_ok : t441.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t443 : Tree := .node Tree.nil 1369544298 (.app (.lam (.app (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t443_ok : t443.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t442 : Tree := .node t441 1369544106 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t443
theorem t442_ok : t442.ok = true := Tree.ok_node (by decide +kernel) t441_ok t443_ok
noncomputable def t445 : Tree := .node Tree.nil 1369544970 (.app (.lam (.app (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t445_ok : t445.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t446 : Tree := .node t445 1369545066 (.app (.lam (.app (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t446_ok : t446.ok = true := Tree.ok_node (by decide +kernel) t445_ok rfl
noncomputable def t444 : Tree := .node t442 1369544346 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t446
theorem t444_ok : t444.ok = true := Tree.ok_node (by decide +kernel) t442_ok t446_ok
noncomputable def t448 : Tree := .node Tree.nil 1369709082 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t448_ok : t448.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t450 : Tree := .node Tree.nil 1380227610 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t450_ok : t450.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t449 : Tree := .node t448 1380215322 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.var 0))) [] (.loop 30) t450
theorem t449_ok : t449.ok = true := Tree.ok_node (by decide +kernel) t448_ok t450_ok
noncomputable def t452 : Tree := .node Tree.nil 1380522522 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t452_ok : t452.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t453 : Tree := .node t452 1410996762 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t453_ok : t453.ok = true := Tree.ok_node (by decide +kernel) t452_ok rfl
noncomputable def t451 : Tree := .node t449 1380353178 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t453
theorem t451_ok : t451.ok = true := Tree.ok_node (by decide +kernel) t449_ok t453_ok
noncomputable def t447 : Tree := .node t444 1369545114 (.app (.lam (.app (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t451
theorem t447_ok : t447.ok = true := Tree.ok_node (by decide +kernel) t444_ok t451_ok
noncomputable def t440 : Tree := .node t433 1369542810 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t447
theorem t440_ok : t440.ok = true := Tree.ok_node (by decide +kernel) t433_ok t447_ok
noncomputable def t426 : Tree := .node t412 1369522842 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t440
theorem t426_ok : t426.ok = true := Tree.ok_node (by decide +kernel) t412_ok t440_ok
noncomputable def t398 : Tree := .node t370 1369048694 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t426
theorem t398_ok : t398.ok = true := Tree.ok_node (by decide +kernel) t370_ok t426_ok
noncomputable def t341 : Tree := .node t284 1360896410 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t398
theorem t341_ok : t341.ok = true := Tree.ok_node (by decide +kernel) t284_ok t398_ok
noncomputable def t227 : Tree := .node t113 682952938 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 1 30) t341
theorem t227_ok : t227.ok = true := Tree.ok_node (by decide +kernel) t113_ok t341_ok
noncomputable def table : Tree := t227
theorem table_ok : table.ok = true := t227_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound30
