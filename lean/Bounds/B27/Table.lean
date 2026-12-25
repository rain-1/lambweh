import BLC.Reg
namespace BLC.Bound27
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
noncomputable def t12 : Tree := .node Tree.nil 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t14 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.reg [(1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t13 : Tree := .node t12 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t14
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok t14_ok
noncomputable def t11 : Tree := .node t9 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) t13
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t9_ok t13_ok
noncomputable def t7 : Tree := .node t3 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.cyc 10) t11
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t3_ok t11_ok
noncomputable def t16 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t18 : Tree := .node Tree.nil 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node t16 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 1) (.ref 3))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.ref 3) (.ref 3)))] [(3, 1)] 0) t18
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t16_ok t18_ok
noncomputable def t20 : Tree := .node Tree.nil 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t22 : Tree := .node Tree.nil 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t21 : Tree := .node t20 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t22
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t20_ok t22_ok
noncomputable def t19 : Tree := .node t17 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t21
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) t17_ok t21_ok
noncomputable def t24 : Tree := .node Tree.nil 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t26 : Tree := .node Tree.nil 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t25 : Tree := .node t24 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [] (.cyc 10) t26
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) t24_ok t26_ok
noncomputable def t28 : Tree := .node Tree.nil 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t29 : Tree := .node t28 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) t28_ok rfl
noncomputable def t27 : Tree := .node t25 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t29
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) t25_ok t29_ok
noncomputable def t23 : Tree := .node t19 43588122 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 1))) [] (.loop 30) t27
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t19_ok t27_ok
noncomputable def t15 : Tree := .node t7 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t23
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) t7_ok t23_ok
noncomputable def t31 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t33 : Tree := .node Tree.nil 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t32 : Tree := .node t31 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) t33
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) t31_ok t33_ok
noncomputable def t35 : Tree := .node Tree.nil 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t37 : Tree := .node Tree.nil 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t36 : Tree := .node t35 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t37
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t35_ok t37_ok
noncomputable def t34 : Tree := .node t32 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) t36
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t32_ok t36_ok
noncomputable def t39 : Tree := .node Tree.nil 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t41 : Tree := .node Tree.nil 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t40 : Tree := .node t39 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) t41
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok t41_ok
noncomputable def t43 : Tree := .node Tree.nil 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t44 : Tree := .node t43 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) t43_ok rfl
noncomputable def t42 : Tree := .node t40 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t44
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t40_ok t44_ok
noncomputable def t38 : Tree := .node t34 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) t42
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) t34_ok t42_ok
noncomputable def t46 : Tree := .node Tree.nil 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t48 : Tree := .node Tree.nil 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t47 : Tree := .node t46 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t48
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) t46_ok t48_ok
noncomputable def t50 : Tree := .node Tree.nil 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t50_ok : t50.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t52 : Tree := .node Tree.nil 168539674 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t52_ok : t52.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t51 : Tree := .node t50 168351258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 1) (.lam (.app (.var 0) (.var 0))))))) [] (.loop 30) t52
theorem t51_ok : t51.ok = true := Tree.ok_node (by decide +kernel) t50_ok t52_ok
noncomputable def t49 : Tree := .node t47 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t51
theorem t49_ok : t49.ok = true := Tree.ok_node (by decide +kernel) t47_ok t51_ok
noncomputable def t54 : Tree := .node Tree.nil 169417242 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 1)))) [] (.loop 30) Tree.nil
theorem t54_ok : t54.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t56 : Tree := .node Tree.nil 171069594 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.lam (.var 0))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t56_ok : t56.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t55 : Tree := .node t54 169974298 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1)))))) [] (.loop 30) t56
theorem t55_ok : t55.ok = true := Tree.ok_node (by decide +kernel) t54_ok t56_ok
noncomputable def t58 : Tree := .node Tree.nil 171183734 (.app (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t58_ok : t58.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t59 : Tree := .node t58 171188634 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t59_ok : t59.ok = true := Tree.ok_node (by decide +kernel) t58_ok rfl
noncomputable def t57 : Tree := .node t55 171183030 (.app (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t59
theorem t57_ok : t57.ok = true := Tree.ok_node (by decide +kernel) t55_ok t59_ok
noncomputable def t53 : Tree := .node t49 168719898 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 1))))) [] (.loop 30) t57
theorem t53_ok : t53.ok = true := Tree.ok_node (by decide +kernel) t49_ok t57_ok
noncomputable def t45 : Tree := .node t38 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t53
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) t38_ok t53_ok
noncomputable def t30 : Tree := .node t15 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t45
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) t15_ok t45_ok
noncomputable def table : Tree := t30
theorem table_ok : table.ok = true := t30_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound27
