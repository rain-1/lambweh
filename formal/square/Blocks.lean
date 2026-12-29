import Numerals
import Arithmetic
import Scan

/-! A conversion is a common reduct. Confluence turns the final one
    into a directed reduction to the explicit, irreducible output. -/
namespace Square
open BLC BLC.Term
local infixl:70 " ◇ " => Term.app

private theorem joinRed {t a b} (ha : Red t a) (hb : Red t b) :
    ∃ c, Red a c ∧ Red b c := by
  suffices q : ∀ {s x y}, Pars s x → Pars s y → ∃ z, Red x z ∧ Red y z from
    q ha.pars hb.pars
  intro s x y p
  induction p generalizing y with
  | refl =>
    intro hy
    refine ⟨y, ?_, .refl _⟩
    induction hy with
    | refl => exact .refl _
    | step e _ ih => exact e.red.trans ih
  | step step _ ih =>
    intro hy
    obtain ⟨w, r, k⟩ := hy.strip step
    obtain ⟨z, rz, rw⟩ := ih k
    exact ⟨z, rz, r.red.trans rw⟩

def Conv (x y : Term) : Prop := ∃ z, Red x z ∧ Red y z
namespace Conv
variable {x y z u v : Term}

theorem ofRed (r : Red x y) : Conv x y := ⟨y, r, .refl _⟩
theorem refl (x) : Conv x x := ofRed (.refl _)
theorem symm (p : Conv x y) : Conv y x :=
  let ⟨w, a, b⟩ := p
  ⟨w, b, a⟩
theorem trans (p : Conv x y) (q : Conv y z) : Conv x z := by
  obtain ⟨_, a, b⟩ := p
  obtain ⟨_, c, d⟩ := q
  obtain ⟨w, r, s⟩ := joinRed b c
  exact ⟨w, a.trans r, d.trans s⟩

theorem left (p : Conv x y) (a : Term) : Conv (x ◇ a) (y ◇ a) := by
  obtain ⟨_, a', b⟩ := p
  exact ⟨_, a'.app (.refl _), b.app (.refl _)⟩
theorem right (p : Conv x y) (a : Term) : Conv (a ◇ x) (a ◇ y) := by
  obtain ⟨_, a', b⟩ := p
  exact ⟨_, (Red.refl a).app a', (Red.refl a).app b⟩

private theorem fixed {x y : Term} (p : Red x y) (hn : Normal x) : y = x := by
  cases p with
  | refl => rfl
  | step s _ => exact False.elim (hn _ s)

theorem finish (c : Conv x y) (p : Red y z) (hn : Normal z) : Red x z := by
  obtain ⟨w, a, b⟩ := c
  obtain ⟨u, r, s⟩ := joinRed b p
  rw [fixed s hn] at r
  exact a.trans r

theorem unique (p : Red x y) (q : Red x z) (hy : Normal y) (hz : Normal z) : y = z := by
  obtain ⟨_, r, s⟩ := joinRed p q
  exact (fixed r hy).symm.trans (fixed s hz)

end Conv

/-- Composition of two blocks multiplies their indices. -/
def block (a : Term) (n : Nat) := C n ◇ a

theorem blocks (a : Term) (m n : Nat) :
    Conv (C n ◇ block a m) (block a (m*n)) := by
  have p := church_first n (block a m)
  simp only [block, ren, ren_C] at p
  exact ⟨_, p.trans (.lam (nest_mul (church_apply m (ren Nat.succ a)) n _)),
    church_first (m*n) a⟩

/-- Lift a single verified action to an arbitrary number of iterations. -/
theorem orbit (a : Term) (rep : Nat → Term) (step : Nat → Nat)
    (action : ∀ i, Conv (a ◇ rep i) (rep (step i))) (n i : Nat) :
    Conv (nest a n (rep i)) (rep (iter step n i)) := by
  induction n with
  | zero => exact Conv.refl _
  | succ n ih => exact (ih.right a).trans (action (iter step n i))

theorem numbers (a : Term) (step : Nat → Nat)
    (action : ∀ i, 0 < i → Red (a ◇ C i) (C (step i)))
    (pos : ∀ i, 0 < i → 0 < step i) (n i : Nat) (hi : 0 < i) :
    Red (block a n ◇ C i) (C (iter step n i)) ∧ 0 < iter step n i := by
  suffices q : Red (nest a n (C i)) (C (iter step n i)) ∧ 0 < iter step n i from
    ⟨(church_apply n a _).trans q.1, q.2⟩
  induction n with
  | zero => exact ⟨.refl _, hi⟩
  | succ n ih =>
    exact ⟨((Red.refl a).app ih.1).trans (action _ ih.2), pos _ ih.2⟩

end Square
