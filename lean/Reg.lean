import BLC.Decide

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
    have := Nat.eq_of_beq_eq_true this
    omega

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

theorem Mem.ren {g p t} (c : closedG g = true) (h : Mem g p t) : ∀ r, Mem g (pren r p) (BLC.ren r t) := by
  induction h with
  | var i => intro r; exact .var _
  | lam _ ih => intro r; exact .lam (ih _)
  | app _ _ i j => intro r; exact .app (i r) (j r)
  | @ref x p t m h _ =>
    intro r
    have z : BLC.fvb t = 0 := by
      have := Mem.fvb c (Mem.ref m h); simp only [pfv] at this; omega
    rw [ren_fix t r (fun i hi => by omega)]
    exact .ref m h

theorem Mem.sub {g p t} (c : closedG g = true) (h : Mem g p t) :
    ∀ s s', (∀ i, Mem g (s i) (s' i)) → Mem g (psub s p) (BLC.sub s' t) := by
  induction h with
  | var i => intro s s' k; exact k i
  | lam _ ih =>
    intro s s' k
    refine .lam (ih _ _ (fun i => ?_))
    cases i with
    | zero => exact .var 0
    | succ i => exact (k i).ren c _
  | app _ _ i j => intro s s' k; exact .app (i _ _ k) (j _ _ k)
  | @ref x p t m h _ =>
    intro s s' k
    have z : BLC.fvb t = 0 := by
      have := Mem.fvb c (Mem.ref m h); simp only [pfv] at this; omega
    rw [sub_fix t s' (fun i hi => by omega)]
    exact .ref m h

theorem Mem.inst {g b a t u} (c : closedG g = true) (h : Mem g b t) (k : Mem g a u) :
    Mem g (pinst b a) (BLC.inst t u) :=
  Mem.sub c h _ _ (fun i => by
    cases i with
    | zero => exact k
    | succ i => exact .var i)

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

/-- One symbolic action: a real head step (`true`) or a case split on the head nonterminal. -/
def hstep (g : Gram) : Pat → Option (Bool × List Pat)
  | .app (.lam b) a => some (true, [pinst b a])
  | .app (.ref x) a => some (false, (prods g x).map (fun r => .app r a))
  | .app f a => (hstep g f).map (fun r => (r.1, r.2.map (fun q => .app q a)))
  | _ => none

theorem hstep_sound {g} (c : closedG g = true) (p : Pat) : ∀ r qs, hstep g p = some (r, qs) →
    ∀ t, Mem g p t → ∃ q, q ∈ qs ∧ (r = true → ∃ u, hs t = some u ∧ Mem g q u) ∧ (r = false → Mem g q t) := by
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
          exact ⟨_, List.mem_singleton.mpr rfl, fun _ => ⟨_, rfl, Mem.inst c m k⟩, fun e => by cases e⟩
    | ref x =>
      simp only [hstep, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      cases m with
      | app m k =>
        cases m with
        | ref mr m =>
          exact ⟨_, List.mem_map.mpr ⟨_, mem_prods.mpr mr, rfl⟩, fun e => by cases e, fun _ => .app m k⟩
    | app f1 f2 =>
      simp only [hstep, Option.map_eq_some_iff, Prod.mk.injEq] at h
      obtain ⟨⟨r', qs'⟩, e, rfl, rfl⟩ := h
      cases m with
      | app m k =>
        obtain ⟨q, mq, h1, h2⟩ := ih r' qs' e _ m
        refine ⟨.app q a, List.mem_map.mpr ⟨q, mq, rfl⟩, fun e => ?_, fun e => .app (h2 e) k⟩
        obtain ⟨u, eu, mu⟩ := h1 e
        exact ⟨_, hs_app eu, .app mu k⟩

def run (g : Gram) (S : Nat) : Nat → Bool → Pat → Bool
  | 0, _, _ => false
  | n+1, moved, p =>
    (moved && incl g 40 p (.ref S)) ||
    match hstep g p with
    | some r => r.2.all (run g S n (moved || r.1))
    | none =>
      match p with
      | .ref x => (prods g x).all (run g S n moved)
      | _ => false

def regCheck (g : Gram) (S : Nat) : Bool := closedG g && (prods g S).all (run g S 40 false)

theorem run_sound {g S} (c : closedG g = true) (K : Nat)
    (IH : ∀ m, m < K → ∀ u, Mem g (.ref S) u → H m u → False) (n : Nat) :
    ∀ moved p, run g S n moved p = true → ∀ t, Mem g p t → ∀ m, H m t → m ≤ K → (moved = true → m < K) → False := by
  induction n with
  | zero => intro moved p h; simp [run] at h
  | succ n ih =>
    intro moved p h t mt m hm le lt
    simp only [run, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with ⟨mv, inc⟩ | h
    · exact IH m (lt mv) t (incl_sound g _ _ _ inc t mt) hm
    · split at h
      · rename_i r e
        obtain ⟨q, mq, h1, h2⟩ := hstep_sound c p r.1 r.2 e t mt
        have hq := List.all_eq_true.mp h q mq
        cases er : r.1 with
        | false =>
          rw [er, Bool.or_false] at hq
          exact ih _ _ hq t (h2 er) m hm le lt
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
          | ref mr mt => exact ih _ _ (List.all_eq_true.mp h _ (mem_prods.mpr mr)) t mt m hm le lt
        · cases h

theorem reg_diverges {g S} (h : regCheck g S = true) : ∀ t, Mem g (.ref S) t → ¬ N t := by
  simp only [regCheck, Bool.and_eq_true] at h
  have main : ∀ K t, Mem g (.ref S) t → H K t → False := by
    intro K
    induction K using Nat.strongRecOn with
    | ind K IH =>
      intro t mt hk
      cases mt with
      | ref mr mt =>
        have := List.all_eq_true.mp h.2 _ (mem_prods.mpr mr)
        exact run_sound h.1 K IH _ _ _ this t mt K hk (Nat.le_refl _) (fun e => by cases e)
  intro t mt k
  obtain ⟨n, hn⟩ := k.head_normalizes
  exact main n t mt hn

def embed : Term → Pat
  | var i => .var i
  | lam b => .lam (embed b)
  | app f a => .app (embed f) (embed a)

theorem mem_embed (g) (t : Term) : Mem g (embed t) t := by
  induction t with
  | var => exact .var _
  | lam _ ih => exact .lam ih
  | app _ _ i j => exact .app i j

/- Certificates: a path through the leftmost-evaluation graph, then a base argument. -/
inductive Base where
  | loop (fuel : Nat)
  | reg (g : Gram) (S : Nat)

def Base.check : Base → Term → Bool
  | .loop n, t => hloop n [] t
  | .reg g S, t => regCheck g S && incl g 60 (embed t) (.ref S)

theorem Base.sound (b : Base) (t : Term) (h : b.check t = true) : ¬ N t := by
  cases b with
  | loop n => exact hloop_not_N n t h
  | reg g S =>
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

def Tree.cert (tr : Tree) (t : Term) : Bool := tr.has (code t 1) t

end BLC
