import BLC.Decide
import BLC.Open33

/-! Regular invariants: a tree grammar of terms closed under head reduction proves divergence.
The grammar is found by untrusted search and only checked here. -/
namespace BLC
open Term

inductive Pat where
  | var (i : Nat)
  | lam (b : Pat)
  | app (f a : Pat)
  | ref (x : Nat)
  deriving DecidableEq, Repr, Inhabited

abbrev Gram := List (Nat × Pat)

inductive Mem (g : Gram) : Pat → Term → Prop where
  | var (i) : Mem g (.var i) (var i)
  | lam {p t} : Mem g p t → Mem g (.lam p) (lam t)
  | app {p q f a} : Mem g p f → Mem g q a → Mem g (.app p q) (app f a)
  | ref {x p t} : (x, p) ∈ g → Mem g p t → Mem g (.ref x) t

def pfv : Pat → Nat
  | .var i => i + 1
  | .lam b => pfv b - 1
  | .app f a => max (pfv f) (pfv a)
  | .ref _ => 0

def closedG (g : Gram) : Bool := g.all (fun r => Nat.beq (pfv r.2) 0)

def prods (g : Gram) (x : Nat) : List Pat := (g.filter (fun r => Nat.beq r.1 x)).map (·.2)

theorem mem_prods {g x p} : p ∈ prods g x ↔ (x, p) ∈ g := by
  simp only [prods, List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨⟨y, q⟩, ⟨h, e⟩, rfl⟩
    have : y = x := Nat.eq_of_beq_eq_true e
    subst this; exact h
  · intro h; exact ⟨(x, p), ⟨h, Nat.beq_refl x⟩, rfl⟩

theorem Mem.fvb {g p t} (c : closedG g = true) (h : Mem g p t) : BLC.fvb t ≤ pfv p := by
  induction h with
  | var => simp [BLC.fvb, pfv]
  | lam _ ih => simp only [BLC.fvb, pfv]; omega
  | app _ _ i j => simp only [BLC.fvb, pfv]; omega
  | ref m _ ih =>
    have := List.all_eq_true.mp c _ m
    simp only [Nat.beq_eq] at this
    simp only [pfv]; omega

def pren (r : Nat → Nat) : Pat → Pat
  | .var i => .var (r i)
  | .lam b => .lam (pren (upr r) b)
  | .app f a => .app (pren r f) (pren r a)
  | .ref x => .ref x

def pup (s : Nat → Pat) : Nat → Pat
  | 0 => .var 0
  | i+1 => pren Nat.succ (s i)

def psub (s : Nat → Pat) : Pat → Pat
  | .var i => s i
  | .lam b => .lam (psub (pup s) b)
  | .app f a => .app (psub s f) (psub s a)
  | .ref x => .ref x

def pscons (a : Pat) : Nat → Pat
  | 0 => a
  | i+1 => .var i

def pinst (b a : Pat) : Pat := psub (pscons a) b

theorem ren_fix (t : Term) : ∀ r, (∀ i, i < fvb t → r i = i) → ren r t = t := by
  induction t with
  | var i => intro r h; simp [ren, h i (Nat.lt_succ_self i)]
  | lam b ih =>
    intro r h
    simp only [ren]; rw [ih]
    intro i hi
    cases i with
    | zero => rfl
    | succ i => simp only [upr]; rw [h i (by simp only [fvb]; omega)]
  | app f a i j =>
    intro r h
    simp only [ren]
    rw [i r (fun k hk => h k (by simp only [fvb]; omega)), j r (fun k hk => h k (by simp only [fvb]; omega))]

theorem sub_fix (t : Term) : ∀ s, (∀ i, i < fvb t → s i = var i) → sub s t = t := by
  induction t with
  | var i => intro s h; exact h i (Nat.lt_succ_self i)
  | lam b ih =>
    intro s h
    simp only [sub]; rw [ih]
    intro i hi
    cases i with
    | zero => rfl
    | succ i => simp only [up]; rw [h i (by simp only [fvb]; omega)]; rfl
  | app f a i j =>
    intro s h
    simp only [sub]
    rw [i s (fun k hk => h k (by simp only [fvb]; omega)), j s (fun k hk => h k (by simp only [fvb]; omega))]

inductive Inst (g : Gram) (P : Term → Prop) : Pat → Term → Prop where
  | var (i) : Inst g P (.var i) (var i)
  | lam {p t} : Inst g P p t → Inst g P (.lam p) (lam t)
  | app {p q f a} : Inst g P p f → Inst g P q a → Inst g P (.app p q) (app f a)
  | ref {x t} : Mem g (.ref x) t → P t → Inst g P (.ref x) t

theorem Inst.mem {g P p t} (h : Inst g P p t) : Mem g p t := by
  induction h with
  | var => exact .var _
  | lam _ ih => exact .lam ih
  | app _ _ i j => exact .app i j
  | ref m _ => exact m

theorem Mem.inst' {g p t} (h : Mem g p t) : Inst g (fun _ => True) p t := by
  induction h with
  | var => exact .var _
  | lam _ ih => exact .lam ih
  | app _ _ i j => exact .app i j
  | ref m h _ => exact .ref (.ref m h) trivial

theorem Mem.closed_ref {g x t} (c : closedG g = true) (h : Mem g (.ref x) t) : BLC.fvb t = 0 := by
  have := Mem.fvb c h; simp only [pfv] at this; omega

theorem Inst.ren {g P p t} (c : closedG g = true) (h : Inst g P p t) : ∀ r, Inst g P (pren r p) (BLC.ren r t) := by
  induction h with
  | var i => intro r; exact .var _
  | lam _ ih => intro r; exact .lam (ih _)
  | app _ _ i j => intro r; exact .app (i r) (j r)
  | ref m h =>
    intro r
    have z := Mem.closed_ref c m
    rw [ren_fix _ r (fun i hi => by omega)]
    exact .ref m h

theorem Inst.sub {g P p t} (c : closedG g = true) (h : Inst g P p t) :
    ∀ s s', (∀ i, Inst g P (s i) (s' i)) → Inst g P (psub s p) (BLC.sub s' t) := by
  induction h with
  | var i => intro s s' k; exact k i
  | lam _ ih =>
    intro s s' k
    refine .lam (ih _ _ (fun i => ?_))
    cases i with
    | zero => exact .var 0
    | succ i => exact (k i).ren c _
  | app _ _ i j => intro s s' k; exact .app (i _ _ k) (j _ _ k)
  | ref m h =>
    intro s s' k
    have z := Mem.closed_ref c m
    rw [sub_fix _ s' (fun i hi => by omega)]
    exact .ref m h

theorem Inst.inst {g P b a t u} (c : closedG g = true) (h : Inst g P b t) (k : Inst g P a u) :
    Inst g P (pinst b a) (BLC.inst t u) :=
  Inst.sub c h _ _ (fun i => by
    cases i with
    | zero => exact k
    | succ i => exact .var i)

def noRef : Pat → Bool
  | .var _ => true
  | .lam b => noRef b
  | .app f a => noRef f && noRef a
  | .ref _ => false

theorem Mem.ground {g P p t} (h : Mem g p t) : noRef p = true → Inst g P p t := by
  induction h with
  | var => intro; exact .var _
  | lam _ ih => intro n; exact .lam (ih n)
  | app _ _ i j => intro n; simp only [noRef, Bool.and_eq_true] at n; exact .app (i n.1) (j n.2)
  | ref => intro n; simp [noRef] at n

def Down (P : Term → Prop) : Prop := (∀ t, P (lam t) → P t) ∧ (∀ f a, P (app f a) → P f ∧ P a)

theorem Mem.inside {g P p t} (d : Down P) (h : Mem g p t) : P t → Inst g P p t := by
  induction h with
  | var => intro; exact .var _
  | lam _ ih => intro q; exact .lam (ih (d.1 _ q))
  | app _ _ i j => intro q; exact .app (i (d.2 _ _ q).1) (j (d.2 _ _ q).2)
  | ref m h _ => intro q; exact .ref (.ref m h) q

/- Sound, incomplete language inclusion. -/
def incl (g : Gram) : Nat → Pat → Pat → Bool
  | 0, p, q => decide (p = q)
  | n+1, p, q => decide (p = q) ||
    ((match p, q with
      | .lam a, .lam b => incl g n a b
      | .app a b, .app c d => incl g n a c && incl g n b d
      | p, .ref y => (prods g y).any (incl g n p)
      | _, _ => false) ||
     (match p with
      | .ref x => (prods g x).all (fun r => incl g n r q)
      | _ => false))

theorem incl_sound (g : Gram) (n : Nat) : ∀ p q, incl g n p q = true → ∀ t, Mem g p t → Mem g q t := by
  induction n with
  | zero => intro p q h t m; simp only [incl, decide_eq_true_eq] at h; subst h; exact m
  | succ n ih =>
    intro p q h t m
    simp only [incl, Bool.or_eq_true, decide_eq_true_eq] at h
    rcases h with h | h | h
    · subst h; exact m
    · split at h
      · cases m with
        | lam m => exact .lam (ih _ _ h _ m)
      · simp only [Bool.and_eq_true] at h
        cases m with
        | app m k => exact .app (ih _ _ h.1 _ m) (ih _ _ h.2 _ k)
      · obtain ⟨r, mr, hr⟩ := List.any_eq_true.mp h
        exact .ref (mem_prods.mp mr) (ih _ _ hr _ m)
      · cases h
    · split at h
      · cases m with
        | ref mr m => exact ih _ _ (List.all_eq_true.mp h _ (mem_prods.mpr mr)) _ m
      · cases h

/- Evaluation lemmas `(x, w)`: every member of `x` head-reduces to a member of `w`. -/
abbrev Lems := List (Nat × Nat)

def target (L : Lems) (x : Nat) : Option Nat := (L.find? (fun r => Nat.beq r.1 x)).map (·.2)

theorem target_mem {L x w} (h : target L x = some w) : (x, w) ∈ L := by
  simp only [target, Option.map_eq_some_iff] at h
  obtain ⟨⟨y, v⟩, e, rfl⟩ := h
  have m := List.mem_of_find?_eq_some e
  have : y = x := Nat.eq_of_beq_eq_true (List.find?_some (p := fun r : Nat × Nat => Nat.beq r.1 x) e)
  subst this; exact m

/-- One symbolic action: a real head step (`true`) or a case split or lemma on the head nonterminal. -/
def hstep (g : Gram) (L : Lems) : Pat → Option (Bool × List Pat)
  | .app (.lam b) a => some (true, [pinst b a])
  | .app (.ref x) a => some (false, (prods g ((target L x).getD x)).map (fun r => .app r a))
  | .app f a => (hstep g L f).map (fun r => (r.1, r.2.map (fun q => .app q a)))
  | _ => none

/-- What a lemma for `x` going to `w` gives on a term, and that `w` has no nonterminals inside. -/
def LemOK (g : Gram) (L : Lems) (P : Term → Prop) : Prop :=
  ∀ x w, target L x = some w → (prods g w).all noRef = true ∧
    ∀ t, Mem g (.ref x) t → P t → ∃ u, HS t u ∧ Mem g (.ref w) u

theorem hstep_sound {g L P} (c : closedG g = true) (d : Down P) (ok : LemOK g L P) (p : Pat) :
    ∀ r qs, hstep g L p = some (r, qs) → ∀ t, Inst g P p t →
      ∃ q, q ∈ qs ∧ (r = true → ∃ u, hs t = some u ∧ Inst g P q u) ∧ (r = false → ∃ u, HS t u ∧ Inst g P q u) := by
  induction p with
  | var => intro r qs h; simp [hstep] at h
  | lam => intro r qs h; simp [hstep] at h
  | ref => intro r qs h; simp [hstep] at h
  | app f a ih _ =>
    intro r qs h t m
    cases f with
    | var => simp [hstep] at h
    | lam b =>
      simp only [hstep, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      cases m with
      | app m k =>
        cases m with
        | lam m =>
          exact ⟨_, List.mem_singleton.mpr rfl, fun _ => ⟨_, rfl, Inst.inst c m k⟩, fun e => (by cases e)⟩
    | ref x =>
      simp only [hstep, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      cases m with
      | app m k =>
        cases m with
        | ref mr pf =>
          cases e : target L x with
          | none =>
            simp only [Option.getD_none]
            cases mr with
            | ref pm m =>
              exact ⟨_, List.mem_map.mpr ⟨_, mem_prods.mpr pm, rfl⟩, fun q => (by cases q),
                fun _ => ⟨_, .refl _, .app (m.inside d pf) k⟩⟩
          | some w =>
            simp only [Option.getD_some]
            obtain ⟨gr, f⟩ := ok x w e
            obtain ⟨u, hu, mu⟩ := f _ mr pf
            cases mu with
            | ref pm mu =>
              refine ⟨_, List.mem_map.mpr ⟨_, mem_prods.mpr pm, rfl⟩, fun q => (by cases q), fun _ => ?_⟩
              exact ⟨_, hu.app _, .app (mu.ground (List.all_eq_true.mp gr _ (mem_prods.mpr pm))) k⟩
    | app f1 f2 =>
      simp only [hstep, Option.map_eq_some_iff, Prod.mk.injEq] at h
      obtain ⟨⟨r', qs'⟩, e, rfl, rfl⟩ := h
      cases m with
      | app m k =>
        obtain ⟨q, mq, h1, h2⟩ := ih r' qs' e _ m
        refine ⟨.app q a, List.mem_map.mpr ⟨q, mq, rfl⟩, fun e => ?_, fun e => ?_⟩
        · obtain ⟨u, eu, mu⟩ := h1 e
          exact ⟨_, hs_app eu, .app mu k⟩
        · obtain ⟨u, eu, mu⟩ := h2 e
          exact ⟨_, eu.app _, .app mu k⟩

def pspine : Pat → List Pat
  | .app f a => .app f a :: pspine f
  | p => [p]

theorem pspine_mem {g P} (p : Pat) : ∀ t, Inst g P p t → ∀ q, q ∈ pspine p → ∃ x, x ∈ spine t ∧ Mem g q x := by
  have self : ∀ t : Term, t ∈ spine t := fun t => by cases t <;> simp [spine]
  induction p with
  | app f a ih _ =>
    intro t m q mq
    simp only [pspine, List.mem_cons] at mq
    rcases mq with e | mq
    · subst e; exact ⟨t, self t, m.mem⟩
    · cases m with
      | app mf ma =>
        obtain ⟨x, mx, h⟩ := ih _ mf q mq
        exact ⟨x, by simp [spine, mx], h⟩
  | var => intro t m q mq; simp only [pspine, List.mem_singleton] at mq; subst mq; exact ⟨t, self t, m.mem⟩
  | lam => intro t m q mq; simp only [pspine, List.mem_singleton] at mq; subst mq; exact ⟨t, self t, m.mem⟩
  | ref => intro t m q mq; simp only [pspine, List.mem_singleton] at mq; subst mq; exact ⟨t, self t, m.mem⟩

def run (g : Gram) (L : Lems) (S : Nat) : Nat → Bool → Pat → Bool
  | 0, _, _ => false
  | n+1, moved, p =>
    (moved && (pspine p).any (fun q => incl g 12 q (.ref S))) ||
    match hstep g L p with
    | some r => r.2.all (run g L S n (moved || r.1))
    | none =>
      match p with
      | .ref x => (prods g x).all (run g L S n moved)
      | _ => false

def isRef : Pat → Bool
  | .ref _ => true
  | _ => false

def lrun (g : Gram) (L : Lems) (w : Nat) : Nat → Pat → Bool
  | 0, _ => false
  | n+1, p =>
    incl g 12 p (.ref w) ||
    match p with
    | .ref y =>
      match target L y with
      | some v => Nat.beq v w
      | none => (prods g y).all (lrun g L w n)
    | p =>
      match hstep g L p with
      | some r => r.2.all (lrun g L w n)
      | none => false

def lemCheck (g : Gram) (L : Lems) : Bool :=
  L.all (fun r => (prods g r.2).all noRef && (prods g r.1).all (fun q => !isRef q && lrun g L r.2 20 q))

def regCheck (g : Gram) (L : Lems) (S : Nat) : Bool :=
  closedG g && lemCheck g L && (prods g S).all (run g L S 30 false)

theorem HS.head {t u} (h : HS t u) : ∀ m, H m t → ∃ m', m' ≤ m ∧ H m' u := by
  induction h with
  | refl => exact fun m h => ⟨m, Nat.le_refl _, h⟩
  | @step t u v e _ ih =>
    intro m hm
    have ht : hh t = some u := by
      cases t with
      | var => simp [hs] at e
      | lam => simp [hs] at e
      | app => exact e
    cases hm with
    | done d => rw [ht] at d; cases d
    | step d hv =>
      rw [ht] at d; cases d
      obtain ⟨m', le, k⟩ := ih _ hv
      exact ⟨m', Nat.le_succ_of_le le, k⟩

theorem down_size (n : Nat) : Down (fun t => size t < n) := by
  constructor
  · intro t h; simp only [size] at h ⊢; omega
  · intro f a h; simp only [size] at h; constructor <;> omega

theorem down_true : Down (fun _ => True) := ⟨fun _ _ => trivial, fun _ _ _ => ⟨trivial, trivial⟩⟩

theorem lrun_sound {g L w P} (c : closedG g = true) (d : Down P) (ok : LemOK g L P) (k : Nat) :
    ∀ p, lrun g L w k p = true → ∀ t, Inst g P p t → ∃ u, HS t u ∧ Mem g (.ref w) u := by
  induction k with
  | zero => intro p h; simp [lrun] at h
  | succ k ih =>
    intro p h t mt
    simp only [lrun, Bool.or_eq_true] at h
    rcases h with inc | h
    · exact ⟨t, .refl _, incl_sound g _ _ _ inc t mt.mem⟩
    · split at h
      · cases mt with
        | ref mt pt =>
          split at h
          · rename_i v e
            have : v = w := Nat.eq_of_beq_eq_true h
            subst this
            exact (ok _ _ e).2 _ mt pt
          · cases mt with
            | ref mr mt => exact ih _ (List.all_eq_true.mp h _ (mem_prods.mpr mr)) t (mt.inside d pt)
      · split at h
        · rename_i r e
          obtain ⟨q, mq, h1, h2⟩ := hstep_sound c d ok _ r.1 r.2 e t mt
          have hq := List.all_eq_true.mp h q mq
          cases er : r.1 with
          | false =>
            obtain ⟨u, hu, mu⟩ := h2 er
            obtain ⟨v, hv, mv⟩ := ih _ hq u mu
            exact ⟨v, hu.trans hv, mv⟩
          | true =>
            obtain ⟨u, eu, mu⟩ := h1 er
            obtain ⟨v, hv, mv⟩ := ih _ hq u mu
            exact ⟨v, .step eu hv, mv⟩
        · cases h

theorem lem_sound {g L} (c : closedG g = true) (h : lemCheck g L = true) : LemOK g L (fun _ => True) := by
  have gr : ∀ x w, target L x = some w → (prods g w).all noRef = true := fun x w e => by
    have := List.all_eq_true.mp h _ (target_mem e)
    simp only [Bool.and_eq_true] at this
    exact this.1
  have main : ∀ n x w, target L x = some w → ∀ t, size t = n → Mem g (.ref x) t → ∃ u, HS t u ∧ Mem g (.ref w) u := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n IH =>
      intro x w e t sz mt
      have ok : LemOK g L (fun s => size s < n) := fun y v e' =>
        ⟨gr y v e', fun s ms lt => IH (size s) lt y v e' s rfl ms⟩
      cases mt with
      | @ref _ p _ mr mt =>
        have := List.all_eq_true.mp h _ (target_mem e)
        simp only [Bool.and_eq_true] at this
        have hp := List.all_eq_true.mp this.2 p (mem_prods.mpr mr)
        simp only [Bool.and_eq_true, Bool.not_eq_true'] at hp
        have inst : Inst g (fun s => size s < n) p t := by
          cases mt with
          | var => exact .var _
          | lam m => exact .lam (m.inside (down_size n) (by simp only [size] at sz; omega))
          | app m k =>
            simp only [size] at sz
            exact .app (m.inside (down_size n) (by omega)) (k.inside (down_size n) (by omega))
          | ref => simp [isRef] at hp
        exact lrun_sound c (down_size n) ok _ _ hp.2 t inst
  exact fun x w e => ⟨gr x w e, fun t mt _ => main _ x w e t rfl mt⟩

theorem run_sound {g L S} (c : closedG g = true) (ok : LemOK g L (fun _ => True)) (K : Nat)
    (IH : ∀ m, m < K → ∀ u, Mem g (.ref S) u → H m u → False) (n : Nat) :
    ∀ moved p, run g L S n moved p = true → ∀ t, Inst g (fun _ => True) p t →
      ∀ m, H m t → m ≤ K → (moved = true → m < K) → False := by
  induction n with
  | zero => intro moved p h; simp [run] at h
  | succ n ih =>
    intro moved p h t mt m hm le lt
    simp only [run, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with ⟨mv, inc⟩ | h
    · obtain ⟨q, mq, inc⟩ := List.any_eq_true.mp inc
      obtain ⟨x, mx, hx⟩ := pspine_mem p t mt q mq
      obtain ⟨m', le', hm'⟩ := spine_le t x mx m hm
      exact IH m' (by have := lt mv; omega) x (incl_sound g _ _ _ inc x hx) hm'
    · split at h
      · rename_i r e
        obtain ⟨q, mq, h1, h2⟩ := hstep_sound c down_true ok p r.1 r.2 e t mt
        have hq := List.all_eq_true.mp h q mq
        cases er : r.1 with
        | false =>
          rw [er, Bool.or_false] at hq
          obtain ⟨u, hu, mu⟩ := h2 er
          obtain ⟨m', le', hm'⟩ := hu.head m hm
          exact ih _ _ hq u mu m' hm' (by omega) (fun e => by have := lt e; omega)
        | true =>
          rw [er, Bool.or_true] at hq
          obtain ⟨u, eu, mu⟩ := h1 er
          have ht : hh t = some u := by
            cases t with
            | var => simp [hs] at eu
            | lam => simp [hs] at eu
            | app => exact eu
          cases hm with
          | done d => rw [ht] at d; cases d
          | step d hv =>
            rw [ht] at d; cases d
            exact ih _ _ hq u mu _ hv (by omega) (fun _ => by omega)
      · split at h
        · cases mt with
          | ref mt _ =>
            cases mt with
            | ref mr mt => exact ih _ _ (List.all_eq_true.mp h _ (mem_prods.mpr mr)) t mt.inst' m hm le lt
        · cases h

/-- Members of a checked grammar have no head normal form. -/
theorem reg_no_hnf {g L S} (h : regCheck g L S = true) : ∀ K t, Mem g (.ref S) t → H K t → False := by
  simp only [regCheck, Bool.and_eq_true] at h
  have ok := lem_sound h.1.1 h.1.2
  intro K
  induction K using Nat.strongRecOn with
  | ind K IH =>
    intro t mt hk
    cases mt with
    | ref mr mt =>
      have := List.all_eq_true.mp h.2 _ (mem_prods.mpr mr)
      exact run_sound h.1.1 ok K IH _ _ _ this t mt.inst' K hk (Nat.le_refl _) (fun e => by cases e)

theorem reg_diverges {g L S} (h : regCheck g L S = true) : ∀ t, Mem g (.ref S) t → ¬ N t := by
  intro t mt k
  obtain ⟨n, hn⟩ := k.head_normalizes
  exact reg_no_hnf h n t mt hn

def embed : Term → Pat
  | var i => .var i
  | lam b => .lam (embed b)
  | app f a => .app (embed f) (embed a)

theorem mem_embed (g) (t : Term) : Mem g (embed t) t := by
  induction t with
  | var => exact .var _
  | lam _ ih => exact .lam ih
  | app _ _ i j => exact .app i j

/- Application closure: one nonterminal `x` whose lambdas, given any member, rewrite to an application. -/
/-- Under any number of lambdas, an application of two members. -/
def appBody (g : Gram) (x : Nat) : Pat → Bool
  | .lam b => appBody g x b
  | p => incl g 20 p (.app (.ref x) (.ref x))

inductive Lams (g : Gram) (x : Nat) : Term → Prop where
  | base {t} : Mem g (.app (.ref x) (.ref x)) t → Lams g x t
  | lam {t} : Lams g x t → Lams g x (lam t)

theorem appBody_sound (g x) (p : Pat) : appBody g x p = true → ∀ t, Mem g p t → Lams g x t := by
  induction p with
  | lam b ih =>
    intro h t m
    cases m with
    | lam m => exact .lam (ih h _ m)
  | var => intro h t m; exact .base (incl_sound g _ _ _ h t m)
  | app => intro h t m; exact .base (incl_sound g _ _ _ h t m)
  | ref => intro h t m; exact .base (incl_sound g _ _ _ h t m)

def appsOK (g : Gram) (x : Nat) : Pat → Bool
  | .lam b => appBody g x (pinst b (.ref x)) && incl g 20 (pinst b (.ref x)) (.ref x)
  | .app f a => decide (f = .ref x) && decide (a = .ref x)
  | _ => false

def appsCheck (g : Gram) (x : Nat) : Bool := closedG g && (prods g x).all (appsOK g x)

theorem apps_step {g x} (h : appsCheck g x = true) (f : Term) :
    ∀ a, Mem g (.ref x) f → Mem g (.ref x) a →
      ∃ u, hs (app f a) = some u ∧ Mem g (.ref x) u ∧ Lams g x u := by
  simp only [appsCheck, Bool.and_eq_true] at h
  have ok : ∀ p t, (x, p) ∈ g → Mem g p t → appsOK g x p = true := fun p _ m _ =>
    List.all_eq_true.mp h.2 p (mem_prods.mpr m)
  induction f with
  | var i =>
    intro a mf _
    cases mf with
    | ref mr m =>
      have q := ok _ _ mr m
      cases m with
      | var => simp [appsOK] at q
      | ref => simp [appsOK] at q
  | lam b _ =>
    intro a mf ma
    cases mf with
    | ref mr m =>
      have q := ok _ _ mr m
      cases m with
      | lam m =>
        simp only [appsOK, Bool.and_eq_true] at q
        have mu := (Inst.inst (P := fun _ => True) h.1 m.inst' ma.inst').mem
        exact ⟨_, rfl, incl_sound g _ _ _ q.2 _ mu, appBody_sound g x _ q.1 _ mu⟩
      | ref => simp [appsOK] at q
  | app f1 f2 ih _ =>
    intro a mf ma
    cases mf with
    | ref mr m =>
      have q := ok _ _ mr m
      cases m with
      | app m1 m2 =>
        simp only [appsOK, Bool.and_eq_true, decide_eq_true_eq] at q
        obtain ⟨rfl, rfl⟩ := q
        obtain ⟨u, e, mu, _⟩ := ih f2 m1 m2
        have pair : Mem g (.app (.ref x) (.ref x)) (app u a) := .app mu ma
        refine ⟨_, hs_app e, ?_, .base pair⟩
        cases pair with
        | app u1 u2 => exact .ref mr (.app u1 u2)
      | ref => simp [appsOK] at q

theorem Lams.head {g x t} (h : Lams g x t) : ∀ n, H n t → ∃ v, Mem g (.app (.ref x) (.ref x)) v ∧ H n v := by
  induction h with
  | base m => exact fun n k => ⟨_, m, k⟩
  | lam _ ih => exact fun n k => ih n (H.lam_iff.mp k)

theorem apps_diverges {g x} (h : appsCheck g x = true) : ∀ t, Mem g (.app (.ref x) (.ref x)) t → ¬ N t := by
  have main : ∀ n t, Mem g (.app (.ref x) (.ref x)) t → H n t → False := by
    intro n
    induction n with
    | zero =>
      intro t m k
      cases m with
      | app mf ma =>
        obtain ⟨u, e, _⟩ := apps_step h _ _ mf ma
        cases k with
        | done d => simp only [hh] at d; rw [e] at d; cases d
    | succ n ih =>
      intro t m k
      cases m with
      | app mf ma =>
        obtain ⟨u, e, _, lu⟩ := apps_step h _ _ mf ma
        cases k with
        | step d hv =>
          simp only [hh] at d; rw [e] at d; cases d
          obtain ⟨v, mv, hv'⟩ := lu.head _ hv
          exact ih _ mv hv'
  intro t m k
  obtain ⟨n, hn⟩ := k.head_normalizes
  exact main n t m hn

/- A path that returns to a renaming of its start. -/
def walkPath : List Nat → Term → Option Term
  | [], t => some t
  | i :: p, t => (succs t)[i]?.bind (walkPath p)

def renOf (l : List Nat) (i : Nat) : Nat := l.getD i i

theorem hs_ren (r) {t u} (h : hs t = some u) : hs (ren r t) = some (ren r u) := by
  rw [ren_eq_sub, ren_eq_sub]; exact hs_sub _ h

theorem hs_ren_none (r) (t : Term) : hs t = none → hs (ren r t) = none := by
  induction t generalizing r with
  | var => intro; rfl
  | lam => intro; rfl
  | app f a ih _ =>
    intro h
    cases f with
    | var => rfl
    | lam b => simp [hs] at h
    | app x y =>
      simp only [hs, Option.map_eq_none_iff] at h
      have := ih r h
      simp only [ren] at this ⊢
      simp only [hs] at this ⊢
      rw [this]; rfl

theorem succs_ren (t : Term) (i : Nat) (r) : ∃ r', (succs (ren r t))[i]? = (succs t)[i]?.map (ren r') := by
  cases e : hs t with
  | some u =>
    refine ⟨r, ?_⟩
    simp only [succs, e, hs_ren r e]
    cases i <;> rfl
  | none =>
    have e' := hs_ren_none r t e
    cases t with
    | var => exact ⟨r, by simp [succs, BLC.hs, ren]⟩
    | lam b =>
      refine ⟨upr r, ?_⟩
      simp only [succs, e, e']; simp only [ren]
      cases i <;> rfl
    | app f a =>
      refine ⟨r, ?_⟩
      simp only [ren] at e' ⊢
      simp only [succs, e, e']
      match i with
      | 0 => rfl
      | 1 => rfl
      | _+2 => rfl

theorem walkPath_ren (p : List Nat) : ∀ t u r, walkPath p t = some u → ∃ r', walkPath p (ren r t) = some (ren r' u) := by
  induction p with
  | nil => intro t u r h; simp only [walkPath, Option.some.injEq] at h; subst h; exact ⟨r, rfl⟩
  | cons i p ih =>
    intro t u r h
    simp only [walkPath, Option.bind_eq_some_iff] at h ⊢
    obtain ⟨v, e, h⟩ := h
    obtain ⟨r', e'⟩ := succs_ren t i r
    rw [e] at e'
    obtain ⟨r'', h'⟩ := ih v u r' h
    exact ⟨r'', _, e', h'⟩

theorem walkPath_trans (p : List Nat) : ∀ t u, p ≠ [] → walkPath p t = some u → Relation.TransGen Below u t := by
  induction p with
  | nil => intro t u h; exact absurd rfl h
  | cons i p ih =>
    intro t u _ h
    simp only [walkPath, Option.bind_eq_some_iff] at h
    obtain ⟨v, e, h⟩ := h
    have m : Below v t := List.mem_of_getElem? e
    cases p with
    | nil => simp only [walkPath, Option.some.injEq] at h; subst h; exact .single m
    | cons j q => exact .trans (ih v u (by simp) h) (.single m)

theorem rcyc_sound {p : List Nat} (ne : p ≠ []) {t r} (h : walkPath p t = some (ren r t)) : ¬ N t := by
  intro k
  have main : ∀ t, Acc (Relation.TransGen Below) t → ∀ r, walkPath p t = some (ren r t) → False := by
    intro t a
    induction a with
    | intro t _ ih =>
      intro r h
      obtain ⟨r', h'⟩ := walkPath_ren p t _ r h
      exact ih _ (walkPath_trans p t _ ne h) r' h'
  exact main t k.acc.transGen r h

/- Certificates: a path through the leftmost-evaluation graph, then a base argument. -/
inductive Base where
  | loop (fuel : Nat)
  | reg (g : Gram) (L : Lems) (S : Nat)
  | cyc (depth : Nat)
  | spine (k fuel : Nat)
  | apps (g : Gram) (x : Nat)
  | rcyc (p r : List Nat)
  | sreg (k : Nat) (g : Gram) (L : Lems) (S : Nat)
  | sloop (d fuel : Nat)
  | open1
  | open2
  | open3
  | open4
  | open5
  | open6
  | open7
  | open8

def Base.check : Base → Term → Bool
  | .loop n, t => hloop n [] t
  | .reg g L S, t => regCheck g L S && incl g 20 (embed t) (.ref S)
  | .cyc n, t => BLC.cyc n [] t
  | .sloop d n, t => BLC.sloop d n [] t
  | .open1, t => decide (t = .app (X1 0) (X1 0))
  | .open2, t => decide (t = .app X2 X2)
  | .open3, t => decide (t = .app (X3 0) (X3 0))
  | .open4, t => decide (t = .app (X4 0) (X4 0))
  | .open5, t => decide (t = .app X5 X5)
  | .open6, t => decide (t = .app X6 X6)
  | .open7, t => decide (t = .app Z (.app Z Z))
  | .open8, t => decide (t = .app (.app Z Z) Z)
  | .rcyc p r, t => !p.isEmpty && decide (walkPath p t = some (ren (renOf r) t))
  | .apps g x, t => appsCheck g x && incl g 20 (embed t) (.app (.ref x) (.ref x))
  | .spine k n, t =>
    match (BLC.spine t)[k]? with
    | some x => hloop n [] x
    | none => false
  | .sreg k g L S, t =>
    match (BLC.spine t)[k]? with
    | some x => regCheck g L S && incl g 20 (embed x) (.ref S)
    | none => false

theorem Base.sound (b : Base) (t : Term) (h : b.check t = true) : ¬ N t := by
  cases b with
  | loop n => exact hloop_not_N n t h
  | cyc n => exact cyc_sound n t h
  | open1 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open1_not_N
  | open2 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open2_not_N
  | open3 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open3_not_N
  | open4 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open4_not_N
  | open5 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open5_not_N
  | open6 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open6_not_N
  | open7 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open7_not_N
  | open8 =>
    simp only [Base.check, decide_eq_true_eq] at h
    subst h; exact open8_not_N
  | sloop d n =>
    intro w
    obtain ⟨m, hm⟩ := w.head_normalizes
    exact sloop_sound d n [] t h m hm (by simp)
  | rcyc p r =>
    simp only [Base.check, Bool.and_eq_true, Bool.not_eq_true', List.isEmpty_eq_false_iff, decide_eq_true_eq] at h
    exact rcyc_sound h.1 h.2
  | apps g x =>
    simp only [Base.check, Bool.and_eq_true] at h
    exact apps_diverges h.1 t (incl_sound g _ _ _ h.2 t (mem_embed g t))
  | spine k n =>
    simp only [Base.check] at h
    split at h
    · rename_i x e
      intro w
      obtain ⟨m, hm⟩ := w.head_normalizes
      obtain ⟨j, _, hj⟩ := spine_le t x (List.mem_of_getElem? e) m hm
      exact hloop_sound n [] x h j hj (by simp)
    · cases h
  | sreg k g L S =>
    simp only [Base.check] at h
    split at h
    · rename_i x e
      simp only [Bool.and_eq_true] at h
      intro w
      obtain ⟨m, hm⟩ := w.head_normalizes
      obtain ⟨j, _, hj⟩ := spine_le t x (List.mem_of_getElem? e) m hm
      exact reg_no_hnf h.1 j x (incl_sound g _ _ _ h.2 x (mem_embed g x)) hj
    · cases h
  | reg g L S =>
    simp only [Base.check, Bool.and_eq_true] at h
    exact reg_diverges h.1 t (incl_sound g _ _ _ h.2 t (mem_embed g t))

def follow : List Nat → Term → Base → Bool
  | [], t, b => b.check t
  | i :: p, t, b =>
    match (succs t)[i]? with
    | some u => follow p u b
    | none => false

theorem follow_sound (p : List Nat) (b : Base) : ∀ t, follow p t b = true → ¬ N t := by
  induction p with
  | nil => exact fun t h => b.sound t h
  | cons i p ih =>
    intro t h k
    simp only [follow] at h
    split at h
    · rename_i u e
      exact ih u h (k.succ (List.mem_of_getElem? e))
    · cases h

/- Search tree of certified divergers, keyed by a number. -/
noncomputable def kcode (t : Term) : Nat → Nat :=
  Term.rec (motive := fun _ => Nat → Nat) (fun i acc => Nat.sub (Nat.mul (Nat.add (Nat.mul 2 (Nat.add (Nat.mul 2 acc) 1)) 2) (Nat.pow 2 i)) 2)
    (fun _ r acc => r (Nat.mul 4 acc)) (fun _ _ f a acc => f (a (Nat.add (Nat.mul 4 acc) 1))) t

def code : Term → Nat → Nat
  | var i, acc => (2 * (2 * acc + 1) + 2) * 2 ^ i - 2
  | lam b, acc => code b (4 * acc)
  | app f a, acc => code f (code a (4 * acc + 1))

inductive Tree where
  | nil
  | node (l : Tree) (k : Nat) (t : Term) (p : List Nat) (b : Base) (r : Tree)

def Tree.ok : Tree → Bool
  | .nil => true
  | .node l _ t p b r => follow p t b && l.ok && r.ok

def Tree.has : Tree → Nat → Term → Bool
  | .nil, _, _ => false
  | .node l k t _ _ r, n, u =>
    bif Nat.beq n k then decide (u = t)
    else bif Nat.ble n k then l.has n u else r.has n u

theorem Tree.sound (tr : Tree) (h : tr.ok = true) (n : Nat) (u : Term) (m : tr.has n u = true) : ¬ N u := by
  induction tr with
  | nil => simp [Tree.has] at m
  | node l k t p b r il ir =>
    simp only [Tree.ok, Bool.and_eq_true] at h
    simp only [Tree.has, cond_eq_ite] at m
    split at m
    · have : u = t := of_decide_eq_true m
      subst this; exact follow_sound p b u h.1.1
    · split at m
      · exact il h.1.2 m
      · exact ir h.2 m

theorem Tree.ok_node {l k t p b r} (a : follow p t b = true) (x : l.ok = true) (y : r.ok = true) :
    (Tree.node l k t p b r).ok = true := by simp [Tree.ok, a, x, y]

noncomputable def Tree.cert (tr : Tree) (t : Term) : Bool := tr.has (kcode t 1) t

end BLC
