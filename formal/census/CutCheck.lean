import CutJoin
namespace Scan.Cut
open Limb.Trap Limb.Trap.Term
local infixl:70 " ◇ " => Term.app

structure Catalog where
  p : Bool
  words : Array Word
  ids : Std.HashMap Word Nat

def payload (d : Catalog) (i : Nat) := d.words[i/2]?.getD []
def odd (i : Nat) := i%2 == 1
def earlier (i : Nat) (w : Word) := w.all (fun a => a < i)
noncomputable def sym (d : Catalog) (i : Nat) : Rel :=
  if i = 0 then bar else if i = 1 then qr d.p else
  bx d.p (odd i) (run (fun j => if _h : j < i then sym d j else bar) (payload d i))
termination_by i
theorem zero (d) : sym d 0 = bar := by rw [sym]; rfl
theorem one (d) : sym d 1 = qr d.p := by rw [sym]; rfl
theorem full (h : 1 < i) (e : earlier i (payload d i)) :
    sym d i = bx d.p (odd i) (run (sym d) (payload d i)) := by
  have a (w : Word) (k : earlier i w) :
      run (fun j => if _h : j < i then sym d j else bar) w = run (sym d) w := by
    induction w with
    | nil => rfl
    | cons j w ih =>
      simp [earlier] at k
      funext x y
      simp only [run,ih (by simpa [earlier] using k.2), k.1, dite_true]
  rw [sym, ite_eq_right (by omega),ite_eq_right (by omega),a _ e]

def index (d : Catalog) (w : Word) (o : Bool) : Option Nat :=
  let i := 2 * d.ids[w]?.getD 0 + o.toNat
  if 1 < i && odd i == o && payload d i == w && earlier i w then some i else none

theorem indexed (a : index d w o = some i) :
    sym d i = bx d.p o (run (sym d) w) := by
  unfold index at a
  dsimp only at a
  split at a
  · rename_i h
    cases a
    simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
    rw [full h.1.1.1 (by rw [h.1.2]; exact h.2),h.1.1.2,h.1.2]
  · contradiction

def act (d : Catalog) (s : Known) (i : Nat) (w : Word) : Option Word := do
  if i = 0 then none
  else if i = 1 then
    let a ← index d w false
    let b ← index d [a] true
    triple d.p s [a] [b]
  else if earlier i (payload d i) then
    if odd i then
      let a ← index d w false
      triple d.p s (payload d i) [a]
    else triple d.p s (payload d i) w
  else none

theorem action (ok : Safe (sym d) s) (g : act d s i w = some v)
    (a : Represents (run (sym d) w) z) (q : sym d i z x) :
    Represents (run (sym d) v) x := by
  unfold act at g
  split at g
  · contradiction
  · rename_i ne
    split at g
    · rename_i e
      subst i
      rw [one] at q
      obtain ⟨j,ha,k⟩ := Option.bind_eq_some_iff.mp g
      obtain ⟨l,hb,r⟩ := Option.bind_eq_some_iff.mp k
      have u := repBox (indexed ha) a
      have t := repBox (indexed hb) u
      rw [show x = Q d.p ◇ z from q]
      exact repBack (.next (sh _ _ _) (sp _ _))
        (tripleRun (zero d) ok r (compose u t _))
    · rename_i ne1
      split at g
      · rename_i prior
        rw [full (by omega) prior] at q
        obtain ⟨t,m,rfl⟩ := q
        split at g
        · rename_i h
          rw [ite_eq_left h]
          obtain ⟨_,ha,r⟩ := Option.bind_eq_some_iff.mp g
          exact repBack (.next (sh _ _ _) (.next (sb _ _ _) .refl))
            (tripleRun (zero d) ok r (compose m (repBox (indexed ha) a) _))
        · rename_i h
          rw [ite_eq_right h]
          exact repBack (.next (sb _ _ _) .refl)
            (tripleRun (zero d) ok g (compose m a _))
      · contradiction

def round (d : Catalog) (s : Known) : Word → Option Word
  | [] => some [0]
  | i::w => (round d s w).bind (act d s i)
theorem simulate (ok : Safe (sym d) s) (g : round d s w = some v) (n : N z)
    (a : run (sym d) w z x) : Represents (run (sym d) v) x := by
  induction w generalizing v x with
  | nil =>
    cases g
    change x = z at a
    subst x
    exact repBar (zero _) n
  | cons i w ih =>
    rw [round] at g
    obtain ⟨_,ga,gb⟩ := Option.bind_eq_some_iff.mp g
    obtain ⟨_,ka,kb⟩ := a
    exact action ok gb (ih ga ka) kb

def add (d : Catalog) (s : Known) (w : Word) : Known :=
  match round d s w with
  | none => s
  | some v => if done s v then s.insert w else s
theorem addSafe (ok : Safe (sym d) s) (w) : Safe (sym d) (add d s w) := by
  unfold add
  split
  · exact ok
  · rename_i v g
    split
    · rename_i h
      intro u m
      rcases Std.HashSet.mem_insert.mp m with e|k
      · have := eq_of_beq e; subst u
        exact fun _ _ n a => quoteNF (doneSound (zero d) ok h) (simulate ok g n a)
      · exact ok u k
    · exact ok

def fold (d : Catalog) (ws : List Word) := ws.foldl (add d) ((∅ : Known).insert [])
theorem safe (d : Catalog) (ws : List Word) : Safe (sym d) (fold d ws) := by
  have aux (s : Known) (ok : Safe (sym d) s) (ys : List Word) :
      Safe (sym d) (ys.foldl (add d) s) := by
    induction ys generalizing s with
    | nil => exact ok
    | cons w _ ih => exact ih _ (addSafe ok w)
  refine aux _ ?_ _
  intro w m
  simp at m
  subst w
  intro z x n a
  change x = z at a
  subst x
  obtain ⟨_,p,h,_⟩ := n
  exact ⟨_,p,h⟩

def check (d : Catalog) (ws : List Word) : Bool :=
  index d [1] true == some 5 && (fold d ws).contains (order d.p [1] [5])
theorem sound (d : Catalog) (ws : List Word) (g : check d ws) : A (program d.p) := by
  simp [check] at g
  have a := repQ (one d)
  have h := repBox (indexed g.1) a
  exact nfback (start _) (quoteNF (safe d ws _ g.2) (compose a h _))
#print axioms sound

def word (l : String) := (l.splitOn " ").filterMap String.toNat?
def read (p : Bool) (s : String) : Catalog × List Word :=
  let parts := s.splitOn "#\n"
  let ws := (((parts.headD "").splitOn "\n").map word).toArray
  let ids := (ws.toList.zipIdx).foldl (fun (t : Std.HashMap Word Nat) (w,i) => t.insert w i) ∅
  (⟨p,ws,ids⟩, ((parts[1]?.getD "").splitOn "\n").map word)

def replay (p : Bool) (s : String) :=
  let (d,ws) := read p s
  check d ws
theorem replaySound (p s) (g : replay p s) : A (program p) :=
  sound (read p s).1 (read p s).2 g
end Scan.Cut
