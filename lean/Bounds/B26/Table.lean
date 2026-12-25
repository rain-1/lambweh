import BLC.Reg
namespace BLC.Bound26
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
noncomputable def t5 : Tree := .node t4 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) t4_ok rfl
noncomputable def t3 : Tree := .node t1 5347866 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t5
theorem t3_ok : t3.ok = true := Tree.ok_node (by decide +kernel) t1_ok t5_ok
noncomputable def t7 : Tree := .node Tree.nil 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.cyc 10) Tree.nil
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t8 : Tree := .node t7 10721818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) Tree.nil
theorem t8_ok : t8.ok = true := Tree.ok_node (by decide +kernel) t7_ok rfl
noncomputable def t10 : Tree := .node Tree.nil 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t11 : Tree := .node t10 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t10_ok rfl
noncomputable def t9 : Tree := .node t8 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) t11
theorem t9_ok : t9.ok = true := Tree.ok_node (by decide +kernel) t8_ok t11_ok
noncomputable def t6 : Tree := .node t3 5839386 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.var 0)) [] (.loop 30) t9
theorem t6_ok : t6.ok = true := Tree.ok_node (by decide +kernel) t3_ok t9_ok
noncomputable def t13 : Tree := .node Tree.nil 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.reg [(1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t14 : Tree := .node t13 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) t13_ok rfl
noncomputable def t16 : Tree := .node Tree.nil 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 1) (.ref 3))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.ref 3) (.ref 3)))] [(3, 1)] 0) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t17 : Tree := .node t16 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) Tree.nil
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t16_ok rfl
noncomputable def t15 : Tree := .node t14 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) t17
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) t14_ok t17_ok
noncomputable def t19 : Tree := .node Tree.nil 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t20 : Tree := .node t19 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) t19_ok rfl
noncomputable def t22 : Tree := .node Tree.nil 84012570 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.lam (.app (.var 2) (.var 2)))))) [] (.loop 30) Tree.nil
theorem t22_ok : t22.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t23 : Tree := .node t22 84269594 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.var 0) (.app (.var 1) (.var 1)))))) [] (.cyc 10) Tree.nil
theorem t23_ok : t23.ok = true := Tree.ok_node (by decide +kernel) t22_ok rfl
noncomputable def t21 : Tree := .node t20 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t23
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) t20_ok t23_ok
noncomputable def t18 : Tree := .node t15 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) t21
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) t15_ok t21_ok
noncomputable def t12 : Tree := .node t6 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) t18
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) t6_ok t18_ok
noncomputable def t25 : Tree := .node Tree.nil 84369526 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t25_ok : t25.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t27 : Tree := .node Tree.nil 84369818 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) Tree.nil
theorem t27_ok : t27.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t26 : Tree := .node t25 84369770 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.lam (.app (.var 1) (.var 1))))) [] (.loop 30) t27
theorem t26_ok : t26.ok = true := Tree.ok_node (by decide +kernel) t25_ok t27_ok
noncomputable def t29 : Tree := .node Tree.nil 84974106 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0)))))) [] (.loop 30) Tree.nil
theorem t29_ok : t29.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t30 : Tree := .node t29 85056026 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1)))))) [] (.loop 30) Tree.nil
theorem t30_ok : t30.ok = true := Tree.ok_node (by decide +kernel) t29_ok rfl
noncomputable def t28 : Tree := .node t26 84482586 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.lam (.var 0)))) [] (.loop 30) t30
theorem t28_ok : t28.ok = true := Tree.ok_node (by decide +kernel) t26_ok t30_ok
noncomputable def t32 : Tree := .node Tree.nil 85355034 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0))))) [] (.loop 30) Tree.nil
theorem t32_ok : t32.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t33 : Tree := .node t32 85367322 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t33_ok : t33.ok = true := Tree.ok_node (by decide +kernel) t32_ok rfl
noncomputable def t35 : Tree := .node Tree.nil 85369194 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [] (.loop 30) Tree.nil
theorem t35_ok : t35.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t36 : Tree := .node t35 85369242 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0] (.spine 1 30) Tree.nil
theorem t36_ok : t36.ok = true := Tree.ok_node (by decide +kernel) t35_ok rfl
noncomputable def t34 : Tree := .node t33 85368950 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.var 0) (.app (.var 0) (.var 0))))) [0, 0] (.loop 30) t36
theorem t34_ok : t34.ok = true := Tree.ok_node (by decide +kernel) t33_ok t36_ok
noncomputable def t31 : Tree := .node t28 85305882 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0)))))) [] (.loop 30) t34
theorem t31_ok : t31.ok = true := Tree.ok_node (by decide +kernel) t28_ok t34_ok
noncomputable def t38 : Tree := .node Tree.nil 85563930 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t38_ok : t38.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t39 : Tree := .node t38 85565558 (.app (.lam (.lam (.app (.var 1) (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.loop 30) Tree.nil
theorem t39_ok : t39.ok = true := Tree.ok_node (by decide +kernel) t38_ok rfl
noncomputable def t41 : Tree := .node Tree.nil 85565850 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t41_ok : t41.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t42 : Tree := .node t41 85594266 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.lam (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t42_ok : t42.ok = true := Tree.ok_node (by decide +kernel) t41_ok rfl
noncomputable def t40 : Tree := .node t39 85565802 (.app (.lam (.app (.var 0) (.app (.var 0) (.var 0)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [0, 0] (.spine 2 30) t42
theorem t40_ok : t40.ok = true := Tree.ok_node (by decide +kernel) t39_ok t42_ok
noncomputable def t44 : Tree := .node Tree.nil 85595562 (.app (.lam (.app (.var 0) (.app (.var 0) (.app (.var 0) (.var 0))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t44_ok : t44.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t45 : Tree := .node t44 85595754 (.app (.lam (.app (.var 0) (.app (.app (.var 0) (.var 0)) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t45_ok : t45.ok = true := Tree.ok_node (by decide +kernel) t44_ok rfl
noncomputable def t47 : Tree := .node Tree.nil 85596522 (.app (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t47_ok : t47.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t48 : Tree := .node t47 85596570 (.app (.lam (.app (.app (.app (.var 0) (.var 0)) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t48_ok : t48.ok = true := Tree.ok_node (by decide +kernel) t47_ok rfl
noncomputable def t46 : Tree := .node t45 85595802 (.app (.lam (.app (.app (.var 0) (.var 0)) (.app (.var 0) (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t48
theorem t46_ok : t46.ok = true := Tree.ok_node (by decide +kernel) t45_ok t48_ok
noncomputable def t43 : Tree := .node t40 85594586 (.app (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t46
theorem t43_ok : t43.ok = true := Tree.ok_node (by decide +kernel) t40_ok t46_ok
noncomputable def t37 : Tree := .node t31 85551642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.app (.var 0) (.var 0))) (.var 0)))) [] (.loop 30) t43
theorem t37_ok : t37.ok = true := Tree.ok_node (by decide +kernel) t31_ok t43_ok
noncomputable def t24 : Tree := .node t12 84309530 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.lam (.app (.app (.var 1) (.var 1)) (.var 0))))) [] (.loop 30) t37
theorem t24_ok : t24.ok = true := Tree.ok_node (by decide +kernel) t12_ok t37_ok
noncomputable def table : Tree := t24
theorem table_ok : table.ok = true := t24_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound26
