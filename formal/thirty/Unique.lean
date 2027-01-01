import Standard

/-! Agreement of the two substitution operations, uniqueness of full
normal forms, and explicit normal-order evaluation to the unique answer. -/
namespace Thirty.Standard
open Church.Beta (T shift)
open Church.Beta.T

def liftAt (k d i : Nat) := if i < d then i else i+k

theorem upLift (k d : Nat) : upr (liftAt k d) = liftAt k (d+1) := by
  funext i
  cases i with
  | zero => simp [upr,liftAt]
  | succ i =>
    simp [upr,liftAt]
    split <;> omega

theorem asRen (x : T) (k d : Nat) : shift k d x = ren (liftAt k d) x := by
  induction x generalizing d with
  | var i => simp [shift,ren,liftAt]; split <;> rfl
  | lam t ih => rw [shift,ren,ih,upLift]
  | app f a l r => rw [shift,ren,l,r]

theorem more (x : T) (d : Nat) : ren Nat.succ (shift d 0 x) = shift (d+1) 0 x := by
  rw [asRen,ren_ren,asRen]
  rfl

def slot (a : T) (d i : Nat) : T := Church.Beta.sub a d (var i)

theorem upSlot (a : T) (d : Nat) : up (slot a d) = slot a (d+1) := by
  funext i
  cases i with
  | zero => simp [up,slot,Church.Beta.sub]
  | succ i =>
    simp [up,slot,Church.Beta.sub]
    split
    · rfl
    · split
      · exact more a d
      · rw [ren]; congr 1; omega

theorem asSub (t a : T) (d : Nat) : Church.Beta.sub a d t = sub (slot a d) t := by
  induction t generalizing d with
  | var => rfl
  | lam t ih => rw [Church.Beta.sub,sub,ih,upSlot]
  | app f a l r => rw [Church.Beta.sub,sub,l,r]

theorem contract (t a : T) : Church.Beta.sub a 0 t = inst t a := by
  have eq : slot a 0 = scons a var := by
    funext i
    cases i <;> simp [slot,Church.Beta.sub,scons]
  rw [asSub,eq,inst]

theorem directed {t u : T} (h : Church.Beta.Red t u) : Red t u := by
  induction h with
  | refl => exact .refl _
  | beta b a => rw [contract]; exact .one (.root _ _)
  | trans _ _ l r => exact l.trans r
  | left _ _ ih => exact ih.app (.refl _)
  | right _ _ ih => exact Red.app (.refl _) ih
  | under _ ih => exact ih.lam

theorem full {t : T} (h : Church.Beta.Normal t) : Normal t := by
  intro u r
  induction r with
  | root => exact h
  | lam _ ih => exact ih h
  | @fn f g a _ ih =>
    cases f with
    | lam => exact h
    | _ => exact ih h.1
  | @arg f a b _ ih =>
    cases f with
    | lam => exact h
    | _ => exact ih h.2

theorem unique {t a b : T} (ra : Red t a) (na : Normal a)
    (rb : Red t b) (nb : Normal b) : a = b := by
  have left := ra.pars
  have right := rb.pars
  clear ra rb
  induction right with
  | refl =>
    cases left with
    | refl => rfl
    | step p q =>
      have qred : ∀ {x y}, Pars x y → Normal x → x = y := by
        intro x y g
        induction g with
        | refl => intro; rfl
        | step s _ ih =>
          intro n
          cases Normal.par_eq s n
          exact ih n
      cases Normal.par_eq p nb
      exact (qred q nb).symm
  | step p _ ih =>
    obtain ⟨w,q,r⟩ := left.strip p
    cases Normal.par_eq q na
    exact ih nb r

/-- Contract a head redex if present. Otherwise descend under a binder
or normalize the operator and operand of a neutral application. -/
inductive Eval : T → T → Prop where
  | var (i) : Eval (var i) (var i)
  | lam {t u} : Eval t u → Eval (lam t) (lam u)
  | ne {f a g b} : Neutral f = true → Eval f g → Eval a b → Eval (app f a) (app g b)
  | head {t u w} : hs t = some u → Eval u w → Eval t w

theorem Eval.sound {t u} (h : Eval t u) : Red t u ∧ Normal u := by
  induction h with
  | var i => exact ⟨.refl _,fun _ s => by cases s⟩
  | lam _ ih => exact ⟨ih.1.lam,fun _ s => by cases s with | lam r => exact ih.2 _ r⟩
  | ne n _ _ l r => exact ⟨l.1.app r.1,neutral_normal_app (neutral_red l.1 n) l.2 r.2⟩
  | head e _ ih => exact ⟨.step (hs_beta e) ih.1,ih.2⟩

theorem N.output {t} (h : N t) : ∃ w, Eval t w := by
  induction h with
  | var i => exact ⟨_,.var i⟩
  | lam _ ih =>
    obtain ⟨_,p⟩ := ih
    exact ⟨_,.lam p⟩
  | ne n _ _ l r =>
    obtain ⟨_,p⟩ := l
    obtain ⟨_,q⟩ := r
    exact ⟨_,.ne n p q⟩
  | head e _ ih =>
    obtain ⟨_,p⟩ := ih
    exact ⟨_,.head e p⟩

theorem evaluate {t u} (h : Church.Beta.Red t u) (n : Church.Beta.Normal u) :
    Eval t u := by
  have r := directed h
  have f := full n
  obtain ⟨w,p⟩ := ((wn_iff_N t).mp ⟨u,r,f⟩).output
  rwa [unique r f p.sound.1 p.sound.2]

theorem same {t a b} (r : Church.Beta.Red t a) (n : Church.Beta.Normal a)
    (p : Church.Beta.Red t b) (q : Church.Beta.Normal b) : a = b :=
  unique (directed r) (full n) (directed p) (full q)

end Thirty.Standard
