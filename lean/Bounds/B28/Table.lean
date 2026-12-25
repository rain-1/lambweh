import BLC.Reg
namespace BLC.Bound28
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
noncomputable def t14 : Tree := .node Tree.nil 21469722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 2)))) [] (.loop 30) Tree.nil
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t13 : Tree := .node t12 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t14
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok t14_ok
noncomputable def t11 : Tree := .node t9 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t13
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t9_ok t13_ok
noncomputable def t7 : Tree := .node t3 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t11
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t3_ok t11_ok
noncomputable def t16 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t18 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node t16 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t18
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t16_ok t18_ok
noncomputable def t20 : Tree := .node Tree.nil 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t22 : Tree := .node Tree.nil 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t21 : Tree := .node t20 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t22
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t20_ok t22_ok
noncomputable def t19 : Tree := .node t17 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) t21
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) t17_ok t21_ok
noncomputable def t24 : Tree := .node Tree.nil 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t26 : Tree := .node Tree.nil 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t25 : Tree := .node t24 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) t26
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) t24_ok t26_ok
noncomputable def t28 : Tree := .node Tree.nil 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t29 : Tree := .node t28 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) t28_ok rfl
noncomputable def t27 : Tree := .node t25 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 0, 1] []) t29
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) t25_ok t29_ok
noncomputable def t23 : Tree := .node t19 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t27
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t19_ok t27_ok
noncomputable def t15 : Tree := .node t7 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t23
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) t7_ok t23_ok
noncomputable def t31 : Tree := .node Tree.nil 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t33 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t32 : Tree := .node t31 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t33
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t31_ok t33_ok
noncomputable def t35 : Tree := .node Tree.nil 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t37 : Tree := .node Tree.nil 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t36 : Tree := .node t35 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t37
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t35_ok t37_ok
noncomputable def t34 : Tree := .node t32 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t36
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t32_ok t36_ok
noncomputable def t39 : Tree := .node Tree.nil 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t41 : Tree := .node Tree.nil 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t40 : Tree := .node t39 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t41
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok t41_ok
noncomputable def t43 : Tree := .node Tree.nil 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t45 : Tree := .node Tree.nil 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t44 : Tree := .node t43 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t45
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok t45_ok
noncomputable def t42 : Tree := .node t40 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t44
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t40_ok t44_ok
noncomputable def t38 : Tree := .node t34 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) t42
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) t34_ok t42_ok
noncomputable def t47 : Tree := .node Tree.nil 85577882 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t49 : Tree := .node Tree.nil 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t48 : Tree := .node t47 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t49
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) t47_ok t49_ok
noncomputable def t51 : Tree := .node Tree.nil 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t53 : Tree := .node Tree.nil 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t52 : Tree := .node t51 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t53
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) t51_ok t53_ok
noncomputable def t50 : Tree := .node t48 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t52
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) t48_ok t52_ok
noncomputable def t55 : Tree := .node Tree.nil 90774042 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.app (.var 0) (.var 0))) [] (.loop 30) Tree.nil
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t57 : Tree := .node Tree.nil 93415962 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.var 0)) [] (.loop 30) Tree.nil
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t56 : Tree := .node t55 93353498 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.var 0)) [] (.loop 30) t57
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) t55_ok t57_ok
noncomputable def t59 : Tree := .node Tree.nil 93430122 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t60 : Tree := .node t59 93430170 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t60_ok : t60.ok = true := Tree.ok_node (by decide +kernel) t59_ok rfl
noncomputable def t58 : Tree := .node t56 93428250 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.var 0)) [] (.loop 30) t60
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) t56_ok t60_ok
noncomputable def t54 : Tree := .node t50 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t58
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) t50_ok t58_ok
noncomputable def t46 : Tree := .node t38 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t54
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) t38_ok t54_ok
noncomputable def t30 : Tree := .node t15 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t46
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) t15_ok t46_ok
noncomputable def t62 : Tree := .node Tree.nil 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t62_ok : t62.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t64 : Tree := .node Tree.nil 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t64_ok : t64.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t63 : Tree := .node t62 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) t64
theorem t63_ok : t63.ok = true := Tree.ok_node (by decide +kernel) t62_ok t64_ok
noncomputable def t66 : Tree := .node Tree.nil 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t68 : Tree := .node Tree.nil 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t67 : Tree := .node t66 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t68
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) t66_ok t68_ok
noncomputable def t65 : Tree := .node t63 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t67
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) t63_ok t67_ok
noncomputable def t70 : Tree := .node Tree.nil 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t72 : Tree := .node Tree.nil 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t71 : Tree := .node t70 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) t72
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) t70_ok t72_ok
noncomputable def t74 : Tree := .node Tree.nil 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t76 : Tree := .node Tree.nil 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [] (.loop 30) Tree.nil
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t75 : Tree := .node t74 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t76
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) t74_ok t76_ok
noncomputable def t73 : Tree := .node t71 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t75
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) t71_ok t75_ok
noncomputable def t69 : Tree := .node t65 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t73
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) t65_ok t73_ok
noncomputable def t78 : Tree := .node Tree.nil 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [] (.loop 30) Tree.nil
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t80 : Tree := .node Tree.nil 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t79 : Tree := .node t78 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) t80
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) t78_ok t80_ok
noncomputable def t82 : Tree := .node Tree.nil 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t84 : Tree := .node Tree.nil 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t83 : Tree := .node t82 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t84
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) t82_ok t84_ok
noncomputable def t81 : Tree := .node t79 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t83
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) t79_ok t83_ok
noncomputable def t86 : Tree := .node Tree.nil 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t88 : Tree := .node Tree.nil 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t87 : Tree := .node t86 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t88
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) t86_ok t88_ok
noncomputable def t90 : Tree := .node Tree.nil 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t91 : Tree := .node t90 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) t90_ok rfl
noncomputable def t89 : Tree := .node t87 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t91
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t87_ok t91_ok
noncomputable def t85 : Tree := .node t81 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [] (.loop 30) t89
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) t81_ok t89_ok
noncomputable def t77 : Tree := .node t69 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) t85
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) t69_ok t85_ok
noncomputable def t93 : Tree := .node Tree.nil 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.var 0)))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.var 0)))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) Tree.nil
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t95 : Tree := .node Tree.nil 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t94 : Tree := .node t93 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [] (.loop 30) t95
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) t93_ok t95_ok
noncomputable def t97 : Tree := .node Tree.nil 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t99 : Tree := .node Tree.nil 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t98 : Tree := .node t97 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t99
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) t97_ok t99_ok
noncomputable def t96 : Tree := .node t94 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [] (.loop 30) t98
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) t94_ok t98_ok
noncomputable def t101 : Tree := .node Tree.nil 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) Tree.nil
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t103 : Tree := .node Tree.nil 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node t101 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t103
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) t101_ok t103_ok
noncomputable def t105 : Tree := .node Tree.nil 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t106 : Tree := .node t105 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) t105_ok rfl
noncomputable def t104 : Tree := .node t102 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t106
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) t102_ok t106_ok
noncomputable def t100 : Tree := .node t96 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [] (.loop 30) t104
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) t96_ok t104_ok
noncomputable def t108 : Tree := .node Tree.nil 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t110 : Tree := .node Tree.nil 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t109 : Tree := .node t108 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t110
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) t108_ok t110_ok
noncomputable def t112 : Tree := .node Tree.nil 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t114 : Tree := .node Tree.nil 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t113 : Tree := .node t112 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t114
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) t112_ok t114_ok
noncomputable def t111 : Tree := .node t109 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t113
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) t109_ok t113_ok
noncomputable def t116 : Tree := .node Tree.nil 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t118 : Tree := .node Tree.nil 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t117 : Tree := .node t116 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) t118
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) t116_ok t118_ok
noncomputable def t120 : Tree := .node Tree.nil 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t121 : Tree := .node t120 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) t120_ok rfl
noncomputable def t119 : Tree := .node t117 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t121
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) t117_ok t121_ok
noncomputable def t115 : Tree := .node t111 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t119
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) t111_ok t119_ok
noncomputable def t107 : Tree := .node t100 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t115
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) t100_ok t115_ok
noncomputable def t92 : Tree := .node t77 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [] (.loop 30) t107
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) t77_ok t107_ok
noncomputable def t61 : Tree := .node t30 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t92
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) t30_ok t92_ok
noncomputable def table : Tree := t61
theorem table_ok : table.ok = true := t61_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound28
