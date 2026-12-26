import Parity
namespace Scan.Interval
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
open Scan.Forward (Gives chain red drop)
open Scan.Parity (I Q K qi sk fk left right)
local infixl:70 " ◇ " => Term.app
local infix:50 " ≽ " => Gives

def src := "010001101000011000011100101011100011000001010"
def h (x : Term) := lam (x ◇ (x ◇ K (var 1) ◇ Q ◇ var 0))
def F := lam (var 0 ◇ h (var 1))
def program := lam (var 0 ◇ var 0) ◇ F
def U : Nat → Term
  | 0 => F
  | n+1 => h (U n)
def wrap : Nat → Term → Term
  | 0, t => t
  | n+1, t => K (wrap n t)
def d : Nat → Nat
  | 0 => 1
  | n+1 => 2 * d n + 1

theorem odd (n) : d n % 2 = 1 := by cases n <;> simp [d] <;> omega
theorem pos (n) : 0 < d n := by have := odd n; omega
theorem mono (a b) (ab : a ≤ b) : d a ≤ d b := by
  induction ab with
  | refl => exact Nat.le_refl _
  | step _ ih => rw [d]; omega

theorem fx (n : Nat) : Fixed (U n) := by
  induction n with
  | zero => constructor <;> intros <;> simp [U,F,h,K,Q,I,lift,subst] <;> omega
  | succ n ih =>
    constructor <;> intros <;> simp [U,h,K,Q,I,lift,subst,ih.1,ih.2] <;> omega
theorem fw (n) (g : Fixed x) : Fixed (wrap n x) := by
  induction n with
  | zero => exact g
  | succ _ ih => exact fk ih

theorem sf (g : Fixed x) : Head (F ◇ x) (x ◇ h x) := by
  have p := Head.root (b := var 0 ◇ h (var 1)) (a := x)
  simpa [F,h,K,I,Q,subst,g.1] using p
theorem sh (n) (g : Fixed y) : Head (U (n+1) ◇ y) (U n ◇ (U n ◇ K y ◇ Q ◇ y)) := by
  have p := Head.root (b := U n ◇ (U n ◇ K (var 1) ◇ Q ◇ var 0)) (a := y)
  simpa [U,h,K,I,Q,subst,g.1,(fx n).2] using p
theorem aux (n) (g : Fixed y) : Fixed (U n ◇ K y ◇ Q ◇ y) := by
  constructor <;> intros <;>
    simp [lift,subst,(fx n).1,(fx n).2,g.1,g.2,K,Q,I]
inductive Spine (y : Term) : Term → Prop
  | start : Spine y (y ◇ a)
  | more : Spine y t → Spine y (t ◇ a)

theorem feed (s : Spine (K y) t) (g : Fixed y) (a : Term) :
    ∃ r, Steps (t ◇ a) r ∧ Spine y r := by
  induction s generalizing a with
  | start => exact ⟨_,.next (.left (sk g _)) .refl,.start⟩
  | @more _ b _ ih =>
    obtain ⟨_,p,h⟩ := ih b
    exact ⟨_,left p a,.more h⟩

theorem flatten (s : Spine x t) (p : Steps x r) (g : Spine y r) :
    ∃ u, Steps t u ∧ Spine y u := by
  induction s with
  | start => exact ⟨_,left p _,.more g⟩
  | more _ ih =>
    obtain ⟨_,b,h⟩ := ih
    exact ⟨_,left b _,.more h⟩

theorem expose (n) (g : Fixed y) : ∃ t, Steps (U n ◇ y) t ∧ Spine y t := by
  induction n generalizing y with
  | zero => exact ⟨_,.next (sf g).beta .refl,.start⟩
  | succ n ih =>
    obtain ⟨_,p,s⟩ := ih (aux n g)
    obtain ⟨_,q,e⟩ := ih (fk g)
    obtain ⟨_,r,h⟩ := feed e g Q
    obtain ⟨_,t,k⟩ := flatten s (left ((left q Q).trans r) y) (.more h)
    exact ⟨_,.next (sh n g).beta (p.trans t),k⟩

theorem projectSpine (h : Spine y t) : t ≽ y := by
  induction h with
  | start => exact drop _ _
  | more _ ih => exact chain (drop _ _) ih

theorem forward (n) (g : Fixed y) : U n ◇ y ≽ y := by
  obtain ⟨_,p,h⟩ := expose n g
  exact chain (red p) (projectSpine h)

theorem two (n k r) (eq : k = d n + r + 1) (g : Fixed y)
    (ih : ∀ a, Steps (U n ◇ wrap (d n + a) y) (wrap a y)) :
    Steps (U n ◇ K (wrap k y) ◇ Q ◇ wrap k y) (wrap r y) := by
  have a : Steps (U n ◇ wrap (k+1) y) (wrap (r+2) y) := by
    rw [show k+1 = d n + (r+2) by omega]
    exact ih _
  exact (left (left a _) _).trans
    (.next (.left (sk (fw (r+1) g) _)) (.next (sk (fw r g) _) .refl))

theorem eat (n) (g : Fixed y) : ∀ a, Steps (U n ◇ wrap (d n + a) y) (wrap a y) := by
  induction n with
  | zero =>
    intro a
    rw [d,Nat.add_comm]
    exact .next (sf (fw (a+1) g)).beta (.next (sk (fw a g) _) .refl)
  | succ n ih =>
    intro a
    exact .next (sh n (fw _ g)).beta ((right _
      (two n _ (d n+a) (by rw [d]; omega) g ih)).trans (ih a))

theorem edge (n k r) (eq : k+1 = d n + r) (g : Fixed y) :
    Steps (U n ◇ K (wrap k y)) (wrap r y) := by
  change Steps (U n ◇ wrap (k+1) y) _
  rw [eq]
  exact eat n g r

def seed (b : Bool) := if b then Q else I
theorem fs (b) : Fixed (seed b) := by cases b; exact Parity.id; exact qi
def ans (b : Bool) (k : Nat) := seed (if k % 2 = 0 then b else !b)
def test (n : Nat) (z : Term) := U n ◇ z ◇ Q
theorem act (n) (g : Fixed y) {v} (p : Steps (U n ◇ K y ◇ Q ◇ y) v) :
    Steps (test (n+1) y) (test n v) :=
  .next (.left (sh n g).beta) (left (right _ p) _)

theorem tests (n) : ∀ b k, k < d n → Steps (test n (wrap k (seed b))) (ans b k) := by
  induction n with
  | zero =>
    intro b k l
    rw [d] at l
    have e : k = 0 := by omega
    subst k
    cases b
    · exact .next (.left (sf Parity.id).beta) (.next (.left .root)
        (.next .root (.next .root (.next (.left (.left .root))
          (.next (.left .root) (.next .root .refl))))))
    · exact .next (.left (sf qi).beta) (.next (.left .root) (.next .root .refl))
  | succ n ih =>
    intro b k l
    rw [d] at l
    have o := odd n
    have g := fw k (fs b)
    have ti : Steps (test n I) I := ih false 0 (pos n)
    rcases Nat.lt_trichotomy (k+1) (d n) with a|a|a
    · have p := ih b (k+1) a
      cases eq : (if (k+1) % 2 = 0 then b else !b) with
      | false =>
        have w : Steps (test n (wrap (k+1) (seed b))) I := by
          unfold ans at p
          rw [eq] at p
          exact p
        exact (act n g ((left w _).trans (show Steps (I ◇ wrap k (seed b)) _
          from .next .root .refl))).trans (ih b k (by omega))
      | true =>
        have w : Steps (test n (wrap (k+1) (seed b))) Q := by
          unfold ans at p
          rw [eq] at p
          exact p
        have out : ans b k = I := by
          unfold ans
          split <;> split at eq <;> cases b <;> first | rfl | contradiction | omega
        rw [out]
        exact (act n g ((left w _).trans (show Steps (Q ◇ wrap k (seed b)) I
          from .next .root .refl))).trans ti
    · have p := edge n k 0 (by omega) (fs b)
      have e : k % 2 = 0 := by omega
      cases b
      · have w : Steps (I ◇ Q ◇ wrap k I) I := .next (.left .root) (.next .root .refl)
        simp only [ans,e,ite_true]
        exact (act n g ((left (left p Q) _).trans w)).trans ti
      · have w : Steps (Q ◇ Q ◇ wrap k Q) (wrap k Q) := .next (.left .root) (.next .root .refl)
        exact (act n g ((left (left p Q) _).trans w)).trans (ih true k (by omega))
    · by_cases eq : k = d n
      · subst k
        have p := edge n (d n) 1 rfl (fs b)
        simp only [ans,o,show ¬(1:Nat) = 0 by decide,ite_false]
        cases b
        · have w : Steps (K I ◇ Q ◇ wrap (d n) I) (wrap (d n) I) :=
            .next (.left .root) (.next .root .refl)
          exact (act n g ((left (left p Q) _).trans w)).trans
            ((left (eat n Parity.id 0) Q).trans (.next .root .refl))
        · have w : Steps (K Q ◇ Q ◇ wrap (d n) Q) I :=
            .next (.left .root) (.next .root .refl)
          exact (act n g ((left (left p Q) _).trans w)).trans ti
      · let r := k - d n - 1
        have p := two n k r (by omega) (fs b) (eat n (fs b))
        have e : ans b k = ans b r := by unfold ans; rw [show k%2 = r%2 by omega]
        rw [e]
        exact (act n g p).trans (ih b r (by omega))

theorem qtest (n) (z : Term) : Steps (U n ◇ Q ◇ z) z := by
  induction n with
  | zero => exact .next (.left (sf qi).beta) (.next (.left .root) (.next .root .refl))
  | succ n ih =>
    have p : Steps (U n ◇ K Q ◇ Q ◇ Q) Q := by
      cases n with
      | zero =>
        exact .next (.left (.left (sf (fk qi)).beta))
          (.next (.left (.left (sk qi _))) (.next (.left .root) (.next .root .refl)))
      | succ m =>
        have a : Steps (U (m+1) ◇ K Q ◇ Q) I := tests (m+1) true 1
          (by have := pos m; rw [d]; omega)
        exact (left a Q).trans (.next .root .refl)
    exact .next (.left (sh n qi).beta) ((left (right _ p) _).trans ih)

theorem endless (m) : ∀ i j k, i < j → k < d i → ¬ Stops (U i ◇ wrap k (U j)) m := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro i j k ij kl s
    cases i with
    | zero =>
      rw [d] at kl
      have e : k = 0 := by omega
      subst k
      obtain ⟨_,l,p⟩ := s.tail (sf (fx j))
      exact ih _ l j (j+1) 0 (by omega) (pos j) p
    | succ i =>
      rw [d] at kl
      have g := fw k (fx j)
      obtain ⟨n,l,p⟩ := s.tail (sh i g)
      rcases Nat.lt_trichotomy (k+1) (d i) with a|a|a
      · obtain ⟨_,u,v⟩ := forward i (aux i g) n p
        obtain ⟨_,u',v'⟩ := project v rfl
        obtain ⟨_,u'',v''⟩ := project v' rfl
        exact ih _ (by omega) i j (k+1) (by omega) a v''
      · have q := edge i k 0 (by omega) (fx j)
        obtain ⟨_,u,v⟩ := p.mono (right _
          ((left (left q Q) _).trans (qtest j (wrap k (U j)))))
        exact ih _ (by omega) i j k (by omega) (by omega) v
      · by_cases eq : k = d i
        · cases j with
          | zero => omega
          | succ b =>
            have q := edge i k 1 (by omega) (fx (b+1))
            obtain ⟨_,u,v⟩ := forward i (aux i g) n p
            obtain ⟨_,u',v'⟩ := v.mono ((left (left q Q) _).trans
              (.next (.left (sk (fx (b+1)) _)) (.next (sh b g).beta .refl)))
            obtain ⟨_,l₁,s₁⟩ := forward b (aux b g) _ v'
            obtain ⟨_,l₂,s₂⟩ := project s₁ rfl
            obtain ⟨_,l₃,s₃⟩ := project s₂ rfl
            have big := mono (i+1) b (by omega)
            rw [d] at big
            have := pos i
            exact ih _ (by omega) b (b+1) (k+1) (by omega) (by omega) s₃
        · let r := k - d i - 1
          have q := two i k r (by omega) (fx j) (eat i (fx j))
          obtain ⟨_,u,v⟩ := p.mono (right _ q)
          exact ih _ (by omega) i j r (by omega) (by omega) v

theorem divergent : ¬ HasNormalForm program := by
  intro hn
  obtain ⟨_,s⟩ := standard hn
  have p : Head program (F ◇ F) := .root
  obtain ⟨_,_,u⟩ := s.tail p
  obtain ⟨k,_,v⟩ := u.tail (sf (fx 0))
  exact endless k 0 1 0 (by decide) (by decide) v

#print axioms divergent
end Scan.Interval
