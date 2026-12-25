import BLC.Reg
namespace BLC.Bound25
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
noncomputable def t7 : Tree := .node t6 10671642 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 1) (.app (.var 0) (.var 0))))) [] (.cyc 10) Tree.nil
theorem t7_ok : t7.ok = true := Tree.ok_node (by decide +kernel) t6_ok rfl
noncomputable def t9 : Tree := .node Tree.nil 21260826 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 0)))))) [] (.loop 30) Tree.nil
theorem t9_ok : t9.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t10 : Tree := .node t9 21273114 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0))))) [] (.loop 30) Tree.nil
theorem t10_ok : t10.ok = true := Tree.ok_node (by decide +kernel) t9_ok rfl
noncomputable def t8 : Tree := .node t7 10721818 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.var 1)))) [] (.loop 30) t10
theorem t8_ok : t8.ok = true := Tree.ok_node (by decide +kernel) t7_ok t10_ok
noncomputable def t5 : Tree := .node t2 5349786 (.app (.lam (.app (.app (.var 0) (.var 0)) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t8
theorem t5_ok : t5.ok = true := Tree.ok_node (by decide +kernel) t2_ok t8_ok
noncomputable def t12 : Tree := .node Tree.nil 21568026 (.app (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.var 0)))) (.lam (.var 0))) [] (.loop 30) Tree.nil
theorem t12_ok : t12.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t13 : Tree := .node t12 42523162 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))) [] (.reg [(1, (.lam (.app (.var 0) (.lam (.app (.var 1) (.var 0)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (1, (.lam (.app (.ref 1) (.var 0))))] [] 0) Tree.nil
theorem t13_ok : t13.ok = true := Tree.ok_node (by decide +kernel) t12_ok rfl
noncomputable def t15 : Tree := .node Tree.nil 42572314 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1))))) [] (.loop 30) Tree.nil
theorem t15_ok : t15.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t16 : Tree := .node t15 42625562 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))) [] (.reg [(1, (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1)))))), (0, (.app (.lam (.app (.var 0) (.var 0))) (.ref 1))), (0, (.app (.ref 1) (.ref 1))), (2, (.lam (.ref 1))), (3, (.app (.ref 1) (.ref 2))), (0, (.app (.ref 1) (.ref 3))), (2, (.lam (.ref 3))), (3, (.app (.ref 3) (.ref 2))), (0, (.app (.ref 3) (.ref 3)))] [(3, 1)] 0) Tree.nil
theorem t16_ok : t16.ok = true := Tree.ok_node (by decide +kernel) t15_ok rfl
noncomputable def t14 : Tree := .node t13 42527258 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.var 0) (.lam (.app (.var 0) (.var 1)))))) [] (.loop 30) t16
theorem t14_ok : t14.ok = true := Tree.ok_node (by decide +kernel) t13_ok t16_ok
noncomputable def t18 : Tree := .node Tree.nil 42782874 (.app (.lam (.app (.var 0) (.lam (.var 1)))) (.lam (.app (.app (.var 0) (.var 0)) (.var 0)))) [] (.loop 30) Tree.nil
theorem t18_ok : t18.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t19 : Tree := .node t18 42797466 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 1)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t19_ok : t19.ok = true := Tree.ok_node (by decide +kernel) t18_ok rfl
noncomputable def t21 : Tree := .node Tree.nil 42798234 (.app (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) Tree.nil
theorem t21_ok : t21.ok = true := Tree.ok_node (by decide +kernel) rfl rfl
noncomputable def t20 : Tree := .node t19 42797674 (.app (.lam (.app (.var 0) (.app (.var 0) (.lam (.var 1))))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t21
theorem t20_ok : t20.ok = true := Tree.ok_node (by decide +kernel) t19_ok t21_ok
noncomputable def t17 : Tree := .node t14 42768922 (.app (.lam (.app (.var 0) (.var 0))) (.lam (.app (.app (.var 0) (.lam (.var 1))) (.var 0)))) [] (.loop 30) t20
theorem t17_ok : t17.ok = true := Tree.ok_node (by decide +kernel) t14_ok t20_ok
noncomputable def t11 : Tree := .node t5 21398682 (.app (.lam (.app (.app (.var 0) (.var 0)) (.lam (.var 0)))) (.lam (.app (.var 0) (.var 0)))) [] (.loop 30) t17
theorem t11_ok : t11.ok = true := Tree.ok_node (by decide +kernel) t5_ok t17_ok
noncomputable def table : Tree := t11
theorem table_ok : table.ok = true := t11_ok
noncomputable def cert : Term → Bool := table.cert
end BLC.Bound25
