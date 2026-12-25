import BLC.Reg
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
noncomputable def t0 : Tree := .node Tree.nil 334362 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.var 0)))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t0_ok : t0.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t2 : Tree := .node Tree.nil 5335578 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t2_ok : t2.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t1 : Tree := .node t0 5273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t2
theorem t1_ok : t1.ok = true := Tree.ok_node (by decide +kernel) t0_ok t2_ok
noncomputable def t4 : Tree := .node Tree.nil 5349738 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t4_ok : t4.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t6 : Tree := .node Tree.nil 5839386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) Tree.nil
theorem t6_ok : t6.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t5 : Tree := .node t4 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t6
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) t4_ok t6_ok
noncomputable def t3 : Tree := .node t1 5347866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))] [(1, 4)] 0) t5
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
noncomputable def t11 : Tree := .node t9 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))] [(1, 4)] 0) t13
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t9_ok t13_ok
noncomputable def t7 : Tree := .node t3 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t11
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t3_ok t11_ok
noncomputable def t16 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t18 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))] [(1, 4)] 0) Tree.nil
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
noncomputable def t24 : Tree := .node Tree.nil 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.var 0)))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.var 0))))] [(1, 4)] 0) Tree.nil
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
noncomputable def t33 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))))] [(1, 4)] 0) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t32 : Tree := .node t31 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t33
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t31_ok t33_ok
noncomputable def t35 : Tree := .node Tree.nil 85170714 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 2))))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t37 : Tree := .node Tree.nil 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t36 : Tree := .node t35 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))))] [(1, 4)] 0) t37
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t35_ok t37_ok
noncomputable def t34 : Tree := .node t32 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))))] [(1, 4)] 0) t36
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t32_ok t36_ok
noncomputable def t39 : Tree := .node Tree.nil 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t41 : Tree := .node Tree.nil 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t40 : Tree := .node t39 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t41
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok t41_ok
noncomputable def t43 : Tree := .node Tree.nil 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t45 : Tree := .node Tree.nil 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t44 : Tree := .node t43 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) t45
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok t45_ok
noncomputable def t42 : Tree := .node t40 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))))] [(1, 4)] 0) t44
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t40_ok t44_ok
noncomputable def t38 : Tree := .node t34 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) t42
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
noncomputable def t66 : Tree := .node Tree.nil 168739738 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t66_ok : t66.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t68 : Tree := .node Tree.nil 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t68_ok : t68.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t67 : Tree := .node t66 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) t68
theorem t67_ok : t67.ok = true := Tree.ok_node (by decide +kernel) t66_ok t68_ok
noncomputable def t65 : Tree := .node t63 168739542 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [0, 1] (.loop 30) t67
theorem t65_ok : t65.ok = true := Tree.ok_node (by decide +kernel) t63_ok t67_ok
noncomputable def t70 : Tree := .node Tree.nil 170612250 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0)))))) [0, 0] (.rcyc [1, 0, 1, 0, 0] [0]) Tree.nil
theorem t70_ok : t70.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t72 : Tree := .node Tree.nil 170710554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0))))) [0, 0] (.rcyc [1, 0, 0] [0]) Tree.nil
theorem t72_ok : t72.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t71 : Tree := .node t70 170613274 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0)))))) [0] (.rcyc [0, 0, 0, 1] [0]) t72
theorem t71_ok : t71.ok = true := Tree.ok_node (by decide +kernel) t70_ok t72_ok
noncomputable def t74 : Tree := .node Tree.nil 170736154 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t74_ok : t74.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t76 : Tree := .node Tree.nil 170738586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t76_ok : t76.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t75 : Tree := .node t74 170738390 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 1] (.loop 30) t76
theorem t75_ok : t75.ok = true := Tree.ok_node (by decide +kernel) t74_ok t76_ok
noncomputable def t73 : Tree := .node t71 170735130 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0))))) [0] (.rcyc [0, 1] [0]) t75
theorem t73_ok : t73.ok = true := Tree.ok_node (by decide +kernel) t71_ok t75_ok
noncomputable def t69 : Tree := .node t65 170112538 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.lam (.app (.var 1) (.var 1)))))) [0] (.rcyc [0, 1, 0] [1]) t73
theorem t69_ok : t69.ok = true := Tree.ok_node (by decide +kernel) t65_ok t73_ok
noncomputable def t78 : Tree := .node Tree.nil 170746218 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 1, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t78_ok : t78.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t80 : Tree := .node Tree.nil 170760730 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0))))) [] (.loop 30) Tree.nil
theorem t80_ok : t80.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t79 : Tree := .node t78 170746266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0, 0] (.rcyc [1, 0] [0]) t80
theorem t79_ok : t79.ok = true := Tree.ok_node (by decide +kernel) t78_ok t80_ok
noncomputable def t82 : Tree := .node Tree.nil 170826266 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1))))) [] (.loop 30) Tree.nil
theorem t82_ok : t82.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t84 : Tree := .node Tree.nil 171103770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0)))) [0] (.rcyc [0, 0, 1] [0]) Tree.nil
theorem t84_ok : t84.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t83 : Tree := .node t82 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) t84
theorem t83_ok : t83.ok = true := Tree.ok_node (by decide +kernel) t82_ok t84_ok
noncomputable def t81 : Tree := .node t79 170813978 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) t83
theorem t81_ok : t81.ok = true := Tree.ok_node (by decide +kernel) t79_ok t83_ok
noncomputable def t86 : Tree := .node Tree.nil 171131802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 1))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t86_ok : t86.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t88 : Tree := .node Tree.nil 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t88_ok : t88.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t87 : Tree := .node t86 171153946 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0)))) [] (.loop 30) t88
theorem t87_ok : t87.ok = true := Tree.ok_node (by decide +kernel) t86_ok t88_ok
noncomputable def t90 : Tree := .node Tree.nil 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t90_ok : t90.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t91 : Tree := .node t90 171191126 (.app (.lam (.app (.var 1) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t91_ok : t91.ok = true := Tree.ok_node (by decide +kernel) t90_ok rfl
noncomputable def t89 : Tree := .node t87 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t91
theorem t89_ok : t89.ok = true := Tree.ok_node (by decide +kernel) t87_ok t91_ok
noncomputable def t85 : Tree := .node t81 171131606 (.app (.lam (.app (.var 1) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 1] (.loop 30) t89
theorem t85_ok : t85.ok = true := Tree.ok_node (by decide +kernel) t81_ok t89_ok
noncomputable def t77 : Tree := .node t69 170745974 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [0, 0] (.rcyc [0, 1] [0, 1]) t85
theorem t77_ok : t77.ok = true := Tree.ok_node (by decide +kernel) t69_ok t85_ok
noncomputable def t93 : Tree := .node Tree.nil 171191510 (.app (.lam (.app (.var 1) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) Tree.nil
theorem t93_ok : t93.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t95 : Tree := .node Tree.nil 171191610 (.app (.lam (.app (.app (.var 0) (.var 1)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t95_ok : t95.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t94 : Tree := .node t93 171191606 (.app (.lam (.app (.app (.var 1) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [0, 1] (.loop 30) t95
theorem t94_ok : t94.ok = true := Tree.ok_node (by decide +kernel) t93_ok t95_ok
noncomputable def t97 : Tree := .node Tree.nil 171191914 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t97_ok : t97.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t99 : Tree := .node Tree.nil 171193046 (.app (.lam (.app (.app (.var 1) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 1] (.loop 30) Tree.nil
theorem t99_ok : t99.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t98 : Tree := .node t97 171191962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t99
theorem t98_ok : t98.ok = true := Tree.ok_node (by decide +kernel) t97_ok t99_ok
noncomputable def t96 : Tree := .node t94 171191706 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 1) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t98
theorem t96_ok : t96.ok = true := Tree.ok_node (by decide +kernel) t94_ok t98_ok
noncomputable def t101 : Tree := .node Tree.nil 171194730 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t101_ok : t101.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t103 : Tree := .node Tree.nil 171534874 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 1)))) [] (.loop 30) Tree.nil
theorem t103_ok : t103.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t102 : Tree := .node t101 171194778 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t103
theorem t102_ok : t102.ok = true := Tree.ok_node (by decide +kernel) t101_ok t103_ok
noncomputable def t105 : Tree := .node Tree.nil 171548790 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.loop 30) Tree.nil
theorem t105_ok : t105.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t106 : Tree := .node t105 171549034 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0, 0] (.spine 2 30) Tree.nil
theorem t106_ok : t106.ok = true := Tree.ok_node (by decide +kernel) t105_ok rfl
noncomputable def t104 : Tree := .node t102 171547162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 1)))) [] (.loop 30) t106
theorem t104_ok : t104.ok = true := Tree.ok_node (by decide +kernel) t102_ok t106_ok
noncomputable def t100 : Tree := .node t96 171193242 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 1)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t104
theorem t100_ok : t100.ok = true := Tree.ok_node (by decide +kernel) t96_ok t104_ok
noncomputable def t108 : Tree := .node Tree.nil 186832410 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) (.var 0)) [0, 0, 0] (.rcyc [1, 0] [0]) Tree.nil
theorem t108_ok : t108.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t110 : Tree := .node Tree.nil 336140826 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t110_ok : t110.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t109 : Tree := .node t108 186882586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) (.var 0)) [] (.loop 30) t110
theorem t109_ok : t109.ok = true := Tree.ok_node (by decide +kernel) t108_ok t110_ok
noncomputable def t112 : Tree := .node Tree.nil 337224090 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t112_ok : t112.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t114 : Tree := .node Tree.nil 337478810 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t114_ok : t114.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t113 : Tree := .node t112 337254042 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) t114
theorem t113_ok : t113.ok = true := Tree.ok_node (by decide +kernel) t112_ok t114_ok
noncomputable def t111 : Tree := .node t109 336754202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 0)))))) [] (.loop 30) t113
theorem t111_ok : t111.ok = true := Tree.ok_node (by decide +kernel) t109_ok t113_ok
noncomputable def t116 : Tree := .node Tree.nil 339859994 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t116_ok : t116.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t118 : Tree := .node Tree.nil 340109850 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t118_ok : t118.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t117 : Tree := .node t116 339974682 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))))] [(1, 4)] 0) t118
theorem t117_ok : t117.ok = true := Tree.ok_node (by decide +kernel) t116_ok t118_ok
noncomputable def t120 : Tree := .node Tree.nil 340171290 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))))] [(1, 4)] 0) Tree.nil
theorem t120_ok : t120.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t121 : Tree := .node t120 340172918 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t121_ok : t121.ok = true := Tree.ok_node (by decide +kernel) t120_ok rfl
noncomputable def t119 : Tree := .node t117 340159002 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))))) [] (.loop 30) t121
theorem t119_ok : t119.ok = true := Tree.ok_node (by decide +kernel) t117_ok t121_ok
noncomputable def t115 : Tree := .node t111 339778074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0))))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))))] [(1, 4)] 0) t119
theorem t115_ok : t115.ok = true := Tree.ok_node (by decide +kernel) t111_ok t119_ok
noncomputable def t107 : Tree := .node t100 171549082 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [0] (.spine 1 30) t115
theorem t107_ok : t107.ok = true := Tree.ok_node (by decide +kernel) t100_ok t115_ok
noncomputable def t92 : Tree := .node t77 171191130 (.app (.lam (.app (.var 0) (.app (.var 1) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [0, 0, 0, 1] (.loop 30) t107
theorem t92_ok : t92.ok = true := Tree.ok_node (by decide +kernel) t77_ok t107_ok
noncomputable def t61 : Tree := .node t30 93919770 (.app (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) (.var 0)) [] (.loop 30) t92
theorem t61_ok : t61.ok = true := Tree.ok_node (by decide +kernel) t30_ok t92_ok
noncomputable def t123 : Tree := .node Tree.nil 340173210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t123_ok : t123.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t125 : Tree := .node Tree.nil 340367898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t125_ok : t125.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t124 : Tree := .node t123 340355610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))))] [(1, 4)] 0) t125
theorem t124_ok : t124.ok = true := Tree.ok_node (by decide +kernel) t123_ok t125_ok
noncomputable def t127 : Tree := .node Tree.nil 340369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.spine 2 30) Tree.nil
theorem t127_ok : t127.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t129 : Tree := .node Tree.nil 340896282 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) Tree.nil
theorem t129_ok : t129.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t128 : Tree := .node t127 340369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0] (.spine 1 30) t129
theorem t128_ok : t128.ok = true := Tree.ok_node (by decide +kernel) t127_ok t129_ok
noncomputable def t126 : Tree := .node t124 340369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [0, 0] (.loop 30) t128
theorem t126_ok : t126.ok = true := Tree.ok_node (by decide +kernel) t124_ok t128_ok
noncomputable def t131 : Tree := .node Tree.nil 340957722 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))))] [(1, 4)] 0) Tree.nil
theorem t131_ok : t131.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t133 : Tree := .node Tree.nil 341461530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t133_ok : t133.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t132 : Tree := .node t131 341387802 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.app (.ref 1) (.lam (.var 0)))), (3, (.app (.ref 2) (.ref 1))), (0, (.app (.ref 1) (.ref 3))), (4, (.app (.ref 3) (.lam (.var 0)))), (5, (.app (.ref 4) (.ref 3))), (0, (.app (.ref 3) (.ref 5))), (6, (.app (.ref 5) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 5))), (0, (.app (.ref 5) (.ref 7))), (6, (.app (.ref 7) (.lam (.var 0)))), (7, (.app (.ref 6) (.ref 7))), (0, (.app (.ref 7) (.ref 7)))] [(3, 1), (5, 1), (7, 1)] 0) t133
theorem t132_ok : t132.ok = true := Tree.ok_node (by decide +kernel) t131_ok t133_ok
noncomputable def t135 : Tree := .node Tree.nil 342112794 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.lam (.var 2)))) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t135_ok : t135.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t137 : Tree := .node Tree.nil 342137370 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t137_ok : t137.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t136 : Tree := .node t135 342125082 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0)))) [] (.loop 30) t137
theorem t136_ok : t136.ok = true := Tree.ok_node (by decide +kernel) t135_ok t137_ok
noncomputable def t134 : Tree := .node t132 341476506 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t136
theorem t134_ok : t134.ok = true := Tree.ok_node (by decide +kernel) t132_ok t136_ok
noncomputable def t130 : Tree := .node t126 340945434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))))] [(1, 4)] 0) t134
theorem t130_ok : t130.ok = true := Tree.ok_node (by decide +kernel) t126_ok t134_ok
noncomputable def t139 : Tree := .node Tree.nil 342247962 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t139_ok : t139.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t141 : Tree := .node Tree.nil 342376602 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t141_ok : t141.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t140 : Tree := .node t139 342262938 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t141
theorem t140_ok : t140.ok = true := Tree.ok_node (by decide +kernel) t139_ok t141_ok
noncomputable def t143 : Tree := .node Tree.nil 342378138 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t143_ok : t143.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t145 : Tree := .node Tree.nil 342378906 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t145_ok : t145.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t144 : Tree := .node t143 342378858 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t145
theorem t144_ok : t144.ok = true := Tree.ok_node (by decide +kernel) t143_ok t145_ok
noncomputable def t142 : Tree := .node t140 342377370 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 2))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t144
theorem t142_ok : t142.ok = true := Tree.ok_node (by decide +kernel) t140_ok t144_ok
noncomputable def t147 : Tree := .node Tree.nil 342381162 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t147_ok : t147.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t149 : Tree := .node Tree.nil 342382890 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t149_ok : t149.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t148 : Tree := .node t147 342381210 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t149
theorem t148_ok : t148.ok = true := Tree.ok_node (by decide +kernel) t147_ok t149_ok
noncomputable def t151 : Tree := .node Tree.nil 342385770 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t151_ok : t151.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t152 : Tree := .node t151 342385818 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t152_ok : t152.ok = true := Tree.ok_node (by decide +kernel) t151_ok rfl
noncomputable def t150 : Tree := .node t148 342383178 (.app (.lam (.app (.app (.var 0) (.lam (.var 0))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t152
theorem t150_ok : t150.ok = true := Tree.ok_node (by decide +kernel) t148_ok t152_ok
noncomputable def t146 : Tree := .node t142 342380970 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t150
theorem t146_ok : t146.ok = true := Tree.ok_node (by decide +kernel) t142_ok t150_ok
noncomputable def t138 : Tree := .node t130 342151322 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t146
theorem t138_ok : t138.ok = true := Tree.ok_node (by decide +kernel) t130_ok t146_ok
noncomputable def t154 : Tree := .node Tree.nil 342432282 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t154_ok : t154.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t156 : Tree := .node Tree.nil 345074202 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.var 0))) [] (.spine 1 30) Tree.nil
theorem t156_ok : t156.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t155 : Tree := .node t154 345011738 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) (.lam (.var 0))) [] (.loop 30) t156
theorem t155_ok : t155.ok = true := Tree.ok_node (by decide +kernel) t154_ok t156_ok
noncomputable def t158 : Tree := .node Tree.nil 345088362 (.app (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t158_ok : t158.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t160 : Tree := .node Tree.nil 354032154 (.app (.lam (.app (.var 0) (.var 0))) (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t160_ok : t160.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t159 : Tree := .node t158 345088410 (.app (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t160
theorem t159_ok : t159.ok = true := Tree.ok_node (by decide +kernel) t158_ok t160_ok
noncomputable def t157 : Tree := .node t155 345086490 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.var 0))) [] (.spine 1 30) t159
theorem t157_ok : t157.ok = true := Tree.ok_node (by decide +kernel) t155_ok t159_ok
noncomputable def t162 : Tree := .node Tree.nil 673412634 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.lam (.app (.var 1) (.lam (.app (.var 2) (.var 0))))))), (0, (.lam (.app (.ref 0) (.lam (.app (.ref 0) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t162_ok : t162.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t164 : Tree := .node Tree.nil 673609242 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.lam (.var 1)))))) [] (.loop 30) Tree.nil
theorem t164_ok : t164.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t163 : Tree := .node t162 673437210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 2))))))) [] (.loop 30) t164
theorem t163_ok : t163.ok = true := Tree.ok_node (by decide +kernel) t162_ok t164_ok
noncomputable def t166 : Tree := .node Tree.nil 674472346 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t166_ok : t166.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t167 : Tree := .node t166 674865562 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 0) (.var 0)) (.var 1))))) [] (.loop 30) Tree.nil
theorem t167_ok : t167.ok = true := Tree.ok_node (by decide +kernel) t166_ok rfl
noncomputable def t165 : Tree := .node t163 674455962 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 0))))) [] (.loop 30) t167
theorem t165_ok : t165.ok = true := Tree.ok_node (by decide +kernel) t163_ok t167_ok
noncomputable def t161 : Tree := .node t157 672733722 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.lam (.var 1))))) [] (.loop 30) t165
theorem t161_ok : t161.ok = true := Tree.ok_node (by decide +kernel) t157_ok t165_ok
noncomputable def t169 : Tree := .node Tree.nil 674957530 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t169_ok : t169.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t171 : Tree := .node Tree.nil 674957722 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t171_ok : t171.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t170 : Tree := .node t169 674957546 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t171
theorem t170_ok : t170.ok = true := Tree.ok_node (by decide +kernel) t169_ok t171_ok
noncomputable def t173 : Tree := .node Tree.nil 679721498 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.lam (.app (.var 2) (.var 1))))))), (0, (.lam (.lam (.app (.ref 0) (.var 1))))), (0, (.lam (.app (.ref 0) (.ref 0))))] 0) Tree.nil
theorem t173_ok : t173.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t175 : Tree := .node Tree.nil 680221210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))))) [0, 0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t175_ok : t175.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t174 : Tree := .node t173 679729690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.lam (.app (.var 1) (.var 2))))))) [] (.loop 30) t175
theorem t174_ok : t174.ok = true := Tree.ok_node (by decide +kernel) t173_ok t175_ok
noncomputable def t172 : Tree := .node t170 679582234 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1))))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))))] [(1, 4)] 0) t174
theorem t172_ok : t172.ok = true := Tree.ok_node (by decide +kernel) t170_ok t174_ok
noncomputable def t177 : Tree := .node Tree.nil 680241690 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 0) (.var 1))))))) [] (.loop 30) Tree.nil
theorem t177_ok : t177.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t179 : Tree := .node Tree.nil 680323610 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 1)) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t179_ok : t179.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t178 : Tree := .node t177 680319514 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.app (.var 1) (.var 0)) (.var 0)))))), (0, (.lam (.app (.app (.ref 0) (.var 0)) (.var 0))))] 0) t179
theorem t178_ok : t178.ok = true := Tree.ok_node (by decide +kernel) t177_ok t179_ok
noncomputable def t181 : Tree := .node Tree.nil 680370294 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.lam (.app (.var 1) (.var 1))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.ref 0)))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t181_ok : t181.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t182 : Tree := .node t181 680370538 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t182_ok : t182.ok = true := Tree.ok_node (by decide +kernel) t181_ok rfl
noncomputable def t180 : Tree := .node t178 680368666 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))))] [(1, 4)] 0) t182
theorem t180_ok : t180.ok = true := Tree.ok_node (by decide +kernel) t178_ok t182_ok
noncomputable def t176 : Tree := .node t172 680225306 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 0) (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.var 0) (.app (.ref 0) (.var 0)))))] 0) t180
theorem t176_ok : t176.ok = true := Tree.ok_node (by decide +kernel) t172_ok t180_ok
noncomputable def t168 : Tree := .node t161 674869402 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.lam (.app (.app (.var 1) (.var 0)) (.var 1))))) [] (.loop 30) t176
theorem t168_ok : t168.ok = true := Tree.ok_node (by decide +kernel) t161_ok t176_ok
noncomputable def t153 : Tree := .node t138 342386250 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 0))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t168
theorem t153_ok : t153.ok = true := Tree.ok_node (by decide +kernel) t138_ok t168_ok
noncomputable def t184 : Tree := .node Tree.nil 680421914 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))))) [0, 0, 0, 0] (.spine 1 30) Tree.nil
theorem t184_ok : t184.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t186 : Tree := .node Tree.nil 680435830 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t186_ok : t186.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t185 : Tree := .node t184 680434202 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))))] [(1, 4)] 0) t186
theorem t185_ok : t185.ok = true := Tree.ok_node (by decide +kernel) t184_ok t186_ok
noncomputable def t188 : Tree := .node Tree.nil 680436122 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t188_ok : t188.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t190 : Tree := .node Tree.nil 681155098 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))))] [(1, 4)] 0) Tree.nil
theorem t190_ok : t190.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t189 : Tree := .node t188 681142810 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))))] [(1, 4)] 0) t190
theorem t189_ok : t189.ok = true := Tree.ok_node (by decide +kernel) t188_ok t190_ok
noncomputable def t187 : Tree := .node t185 680436074 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t189
theorem t187_ok : t187.ok = true := Tree.ok_node (by decide +kernel) t185_ok t189_ok
noncomputable def t192 : Tree := .node Tree.nil 681156970 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.spine 2 30) Tree.nil
theorem t192_ok : t192.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t194 : Tree := .node Tree.nil 681798170 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0))))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) Tree.nil
theorem t194_ok : t194.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t193 : Tree := .node t192 681157018 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0] (.spine 1 30) t194
theorem t193_ok : t193.ok = true := Tree.ok_node (by decide +kernel) t192_ok t194_ok
noncomputable def t196 : Tree := .node Tree.nil 681994778 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))))] [(1, 4)] 0) Tree.nil
theorem t196_ok : t196.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t198 : Tree := .node Tree.nil 682008694 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [0, 0] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 1) (.ref 3))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.ref 3) (.ref 3)))] [(3, 1)] 0) Tree.nil
theorem t198_ok : t198.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t197 : Tree := .node t196 682007066 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1)))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))))] [(1, 4)] 0) t198
theorem t197_ok : t197.ok = true := Tree.ok_node (by decide +kernel) t196_ok t198_ok
noncomputable def t195 : Tree := .node t193 681814554 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1))))))) [0, 0, 0] (.spine 1 30) t197
theorem t195_ok : t195.ok = true := Tree.ok_node (by decide +kernel) t193_ok t197_ok
noncomputable def t191 : Tree := .node t187 681156726 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [0, 0] (.loop 30) t195
theorem t191_ok : t191.ok = true := Tree.ok_node (by decide +kernel) t187_ok t195_ok
noncomputable def t200 : Tree := .node Tree.nil 682008986 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.ref 1))), (0, (.app (.app (.ref 1) (.ref 1)) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.app (.ref 1) (.ref 3)) (.ref 1))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.app (.ref 3) (.ref 3)) (.ref 1)))] [(3, 1)] 0) Tree.nil
theorem t200_ok : t200.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t202 : Tree := .node Tree.nil 682781210 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))))] [(1, 4)] 0) Tree.nil
theorem t202_ok : t202.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t201 : Tree := .node t200 682207770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1))))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))))] [(1, 4)] 0) t202
theorem t201_ok : t201.ok = true := Tree.ok_node (by decide +kernel) t200_ok t202_ok
noncomputable def t204 : Tree := .node Tree.nil 682938522 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t204_ok : t204.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t206 : Tree := .node Tree.nil 682952938 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0, 0] (.spine 1 30) Tree.nil
theorem t206_ok : t206.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t205 : Tree := .node t204 682952922 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) t206
theorem t205_ok : t205.ok = true := Tree.ok_node (by decide +kernel) t204_ok t206_ok
noncomputable def t203 : Tree := .node t201 682924570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0))))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) t205
theorem t203_ok : t203.ok = true := Tree.ok_node (by decide +kernel) t201_ok t205_ok
noncomputable def t208 : Tree := .node Tree.nil 682953322 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t208_ok : t208.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t210 : Tree := .node Tree.nil 684216474 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.lam (.var 0)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t210_ok : t210.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t209 : Tree := .node t208 682953882 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 0))), (1, (.lam (.app (.var 0) (.app (.var 0) (.var 0))))), (1, (.app (.ref 1) (.ref 3))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.var 0) (.app (.var 0) (.var 0)))))] [(1, 4)] 0) t210
theorem t209_ok : t209.ok = true := Tree.ok_node (by decide +kernel) t208_ok t210_ok
noncomputable def t212 : Tree := .node Tree.nil 684255770 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t212_ok : t212.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t213 : Tree := .node t212 684300826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))) [0] (.reg [(0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0)))), (1, (.app (.ref 3) (.ref 3))), (3, (.lam (.ref 1))), (4, (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))))] [(1, 4)] 0) Tree.nil
theorem t213_ok : t213.ok = true := Tree.ok_node (by decide +kernel) t212_ok rfl
noncomputable def t211 : Tree := .node t209 684251674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.var 0) (.var 0)))), (0, (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0)))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t213
theorem t211_ok : t211.ok = true := Tree.ok_node (by decide +kernel) t209_ok t213_ok
noncomputable def t207 : Tree := .node t203 682953114 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t211
theorem t207_ok : t207.ok = true := Tree.ok_node (by decide +kernel) t203_ok t211_ok
noncomputable def t199 : Tree := .node t191 682008938 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.ref 1))), (2, (.app (.ref 1) (.ref 1))), (0, (.app (.ref 1) (.ref 2))), (3, (.lam (.ref 2))), (4, (.app (.ref 2) (.ref 3))), (0, (.app (.ref 2) (.ref 4))), (5, (.lam (.ref 1))), (6, (.app (.ref 1) (.ref 5))), (0, (.app (.app (.ref 1) (.ref 6)) (.ref 4))), (7, (.lam (.ref 6))), (8, (.app (.ref 6) (.ref 7))), (0, (.app (.app (.ref 6) (.ref 8)) (.ref 4))), (9, (.lam (.ref 8))), (10, (.app (.ref 8) (.ref 9))), (0, (.app (.app (.ref 8) (.ref 10)) (.ref 4))), (11, (.lam (.ref 10))), (12, (.app (.ref 10) (.ref 11))), (0, (.app (.app (.ref 10) (.ref 12)) (.ref 4))), (11, (.lam (.ref 12))), (12, (.app (.ref 12) (.ref 11))), (0, (.app (.app (.ref 12) (.ref 12)) (.ref 4)))] [(6, 1), (8, 1), (10, 1), (12, 1)] 0) t207
theorem t199_ok : t199.ok = true := Tree.ok_node (by decide +kernel) t191_ok t207_ok
noncomputable def t215 : Tree := .node Tree.nil 684302698 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t215_ok : t215.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t217 : Tree := .node Tree.nil 684354074 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t217_ok : t217.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t216 : Tree := .node t215 684302746 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t217
theorem t216_ok : t216.ok = true := Tree.ok_node (by decide +kernel) t215_ok t217_ok
noncomputable def t219 : Tree := .node Tree.nil 684497434 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) Tree.nil
theorem t219_ok : t219.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t221 : Tree := .node Tree.nil 684524150 (.app (.lam (.lam (.app (.var 1) (.lam (.var 2))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t221_ok : t221.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t220 : Tree := .node t219 684511386 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t221
theorem t220_ok : t220.ok = true := Tree.ok_node (by decide +kernel) t219_ok t221_ok
noncomputable def t218 : Tree := .node t216 684413082 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t220
theorem t218_ok : t218.ok = true := Tree.ok_node (by decide +kernel) t216_ok t220_ok
noncomputable def t223 : Tree := .node Tree.nil 684525802 (.app (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 1 30) Tree.nil
theorem t223_ok : t223.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t225 : Tree := .node Tree.nil 684526186 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t225_ok : t225.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t224 : Tree := .node t223 684525978 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0] (.spine 1 30) t225
theorem t224_ok : t224.ok = true := Tree.ok_node (by decide +kernel) t223_ok t225_ok
noncomputable def t227 : Tree := .node Tree.nil 684753306 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t227_ok : t227.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t228 : Tree := .node t227 684756378 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t228_ok : t228.ok = true := Tree.ok_node (by decide +kernel) t227_ok rfl
noncomputable def t226 : Tree := .node t224 684526746 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t228
theorem t226_ok : t226.ok = true := Tree.ok_node (by decide +kernel) t224_ok t228_ok
noncomputable def t222 : Tree := .node t218 684525786 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0))))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t226
theorem t222_ok : t222.ok = true := Tree.ok_node (by decide +kernel) t218_ok t226_ok
noncomputable def t230 : Tree := .node Tree.nil 684759402 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t230_ok : t230.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t232 : Tree := .node Tree.nil 684761962 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t232_ok : t232.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t231 : Tree := .node t230 684759450 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t232
theorem t231_ok : t231.ok = true := Tree.ok_node (by decide +kernel) t230_ok t232_ok
noncomputable def t234 : Tree := .node Tree.nil 684762730 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t234_ok : t234.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t236 : Tree := .node Tree.nil 684763562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t236_ok : t236.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t235 : Tree := .node t234 684762778 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t236
theorem t235_ok : t235.ok = true := Tree.ok_node (by decide +kernel) t234_ok t236_ok
noncomputable def t233 : Tree := .node t231 684762026 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t235
theorem t233_ok : t233.ok = true := Tree.ok_node (by decide +kernel) t231_ok t235_ok
noncomputable def t238 : Tree := .node Tree.nil 684766362 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t238_ok : t238.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t240 : Tree := .node Tree.nil 684771562 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 0) (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t240_ok : t240.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t239 : Tree := .node t238 684771546 (.app (.lam (.app (.app (.var 0) (.lam (.app (.var 1) (.var 0)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t240
theorem t239_ok : t239.ok = true := Tree.ok_node (by decide +kernel) t238_ok t240_ok
noncomputable def t242 : Tree := .node Tree.nil 684771946 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.lam (.var 1)))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t242_ok : t242.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t243 : Tree := .node t242 684772506 (.app (.lam (.app (.app (.app (.var 0) (.lam (.var 1))) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t243_ok : t243.ok = true := Tree.ok_node (by decide +kernel) t242_ok rfl
noncomputable def t241 : Tree := .node t239 684771738 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t243
theorem t241_ok : t241.ok = true := Tree.ok_node (by decide +kernel) t239_ok t243_ok
noncomputable def t237 : Tree := .node t233 684765802 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t241
theorem t237_ok : t237.ok = true := Tree.ok_node (by decide +kernel) t233_ok t241_ok
noncomputable def t229 : Tree := .node t222 684756634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.app (.var 0) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t237
theorem t229_ok : t229.ok = true := Tree.ok_node (by decide +kernel) t222_ok t237_ok
noncomputable def t214 : Tree := .node t199 684302454 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t229
theorem t214_ok : t214.ok = true := Tree.ok_node (by decide +kernel) t199_ok t229_ok
noncomputable def t183 : Tree := .node t153 680370586 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.apps [(0, (.app (.ref 0) (.ref 0))), (0, (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))), (0, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.lam (.app (.ref 0) (.var 0))))] 0) t214
theorem t183_ok : t183.ok = true := Tree.ok_node (by decide +kernel) t153_ok t214_ok
noncomputable def t122 : Tree := .node t61 340173162 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t183
theorem t122_ok : t122.ok = true := Tree.ok_node (by decide +kernel) t61_ok t183_ok
noncomputable def table : Tree := t122
theorem table_ok : table.ok = true := t122_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound29
