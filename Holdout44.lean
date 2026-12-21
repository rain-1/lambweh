import Init

/-!
# The 44-bit binary lambda calculus holdout

This file is a problem statement. It uses only Lean 4's core library.

    (λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))

Does this exact closed term have a full beta-normal form?
Reduction is allowed everywhere, including under lambdas. There is no
eta rule. The question concerns existence of a finite normalizing path.

To solve it, prove ONE of the following declarations in namespace Holdout44.

    theorem normalizes : Normalizes holdout
    theorem diverges   : ¬ Normalizes holdout

Equivalently, prove `Answer true` or prove `Answer false`. An unspecified
Boolean or an appeal to excluded middle would leave the question open.
-/

namespace Holdout44

/-- Zero-based de Bruijn syntax. Index 0 refers to the nearest binder. -/
inductive Term where
  | var (index : Nat)
  | lam (body : Term)
  | app (fn arg : Term)
  deriving Repr, DecidableEq

open Term

/-- The literal program, before even the first self-application step. -/
def holdout : Term :=
  app (lam (app (var 0) (var 0)))
      (lam (app (var 0)
        (app (var 0)
          (lam (app (var 1)
            (lam (lam (app (var 2) (app (var 1) (var 0))))))))))

/- Check that the input is closed and is exactly the intended BLC string. -/

def wellScoped (depth : Nat) : Term → Bool
  | var i   => decide (i < depth)
  | lam t   => wellScoped (depth + 1) t
  | app f a => wellScoped depth f && wellScoped depth a

def encodeIndex : Nat → String
  | 0     => "10"
  | i + 1 => "1" ++ encodeIndex i

def encode : Term → String
  | var i   => encodeIndex i
  | lam t   => "00" ++ encode t
  | app f a => "01" ++ encode f ++ encode a

theorem closed : wellScoped 0 holdout = true := by decide

theorem exactInput :
    encode holdout = "01000110100001100110000111000000111100111010" := by decide

theorem bitLength : (encode holdout).length = 44 := by decide

/- Capture-avoiding substitution, including for open subterms. -/

/-- Raise free indices by one when passing a new binder. -/
def lift (cut : Nat) : Term → Term
  | var i   => if i < cut then var i else var (i + 1)
  | lam t   => lam (lift (cut + 1) t)
  | app f a => app (lift cut f) (lift cut a)

/-- Substitute `arg` for index `k` and remove that binder. Indices above
it decrease by one. Under a lambda, lift the incoming argument first. -/
def subst (k : Nat) (arg : Term) : Term → Term
  | var i   => if i < k then var i else if i = k then arg else var (i - 1)
  | lam t   => lam (subst (k + 1) (lift 0 arg) t)
  | app f a => app (subst k arg f) (subst k arg a)

/-- One beta contraction at any position in a finite term. -/
inductive Beta : Term → Term → Prop where
  | root (body arg : Term) :
      Beta (app (lam body) arg) (subst 0 arg body)
  | underLam {t u : Term} : Beta t u → Beta (lam t) (lam u)
  | fn {f g a : Term} : Beta f g → Beta (app f a) (app g a)
  | arg {f a b : Term} : Beta a b → Beta (app f a) (app f b)

/-- A finite sequence of zero or more beta steps. -/
inductive Reduces : Term → Term → Prop where
  | refl (t : Term) : Reduces t t
  | step {t u v : Term} : Beta t u → Reduces u v → Reduces t v

/-- No beta-redex occurs anywhere. -/
def Normal (t : Term) : Prop := ∀ u, ¬ Beta t u

/-- Some finite reduction reaches a full beta-normal form. -/
def Normalizes (t : Term) : Prop := ∃ u, Reduces t u ∧ Normal u

/-- The open problem, with a specific Boolean verdict supplied by the solver. -/
def Answer : Bool → Prop
  | true  => Normalizes holdout
  | false => ¬ Normalizes holdout

/-- A positive answer exhibits a reachable normal form. -/
theorem positiveStatement :
    Answer true ↔ ∃ u, Reduces holdout u ∧ Normal u := Iff.rfl

/-- A negative answer rules out every reachable normal form.
An infinite path alone would not meet this specification. -/
theorem negativeStatement :
    Answer false ↔ ∀ u, Reduces holdout u → ¬ Normal u := by
  constructor
  · intro no u path nf
    exact no ⟨u, path, nf⟩
  · intro none witness
    obtain ⟨u, path, nf⟩ := witness
    exact none u path nf

/- Sanity checks on the semantics. No verdict about the holdout is assumed. -/

-- (λx. λy. x) z → λy. z, with z free, even under the new binder.
example : Beta (app (lam (lam (var 1))) (var 0)) (lam (var 1)) :=
  Beta.root _ _

-- The old outer variable moves down one index when the binder disappears.
example : Beta (app (lam (var 1)) (var 2)) (var 0) :=
  Beta.root _ _

-- A weak head normal form can still have a redex under its lambda.
example : ¬ Normal (lam (app (lam (var 0)) (var 0))) := by
  intro h
  exact h _ (Beta.underLam (Beta.root _ _))

end Holdout44
