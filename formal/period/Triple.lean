import Bounds

/-!
The actual 50-bit triple square of note 258. One extra occurrence of u
iterates an entire nested-square update. Its exact score is still small
enough to apply the domination calculus of Bounds.lean.
-/
namespace Period.Triple
open BLC BLC.Term Square Bounds
local infixl:70 " ◇ " => Term.app

def program := lam (var 0 ◇ var 0 ◇ var 0) ◇ S

theorem input :
    Scan.enc program = "01000101101010000101100001011000000111001110101010" ∧
    fvb program = 0 ∧ size program = 50 := by decide +kernel

def p (j : Nat) := iter g (iter g (j-1) 16) j
def d (a : Nat) := iter h (iter p (a-1) k3) a
def index := iter d e 1
local notation "score" => (32*2^index-28)
def J (n : Nat) := iter (fun z => 2^z) n n

private theorem run {f : Nat → Nat} {rep : Nat → Term}
    (act : ∀ a, 0 < a → Conv (S ◇ rep a) (rep (f a)))
    (pos : ∀ a, 0 < a → 0 < f a) (n a : Nat) (ha : 0 < a) :
    Conv (nest S n (rep a)) (rep (iter f n a)) ∧ 0 < iter f n a := by
  induction n with
  | zero => exact ⟨Conv.refl _, ha⟩
  | succ n ih => exact ⟨(ih.1.right _).trans (act _ ih.2), pos _ ih.2⟩

private theorem iter_pos {f : Nat → Nat} (pos : ∀ a, 0 < a → 0 < f a)
    (n a : Nat) (ha : 0 < a) : 0 < iter f n a := by
  induction n with
  | zero => exact ha
  | succ n ih => exact pos _ ih

private theorem p_pos (j : Nat) (hj : 0 < j) : 0 < p j :=
  iter_pos (fun t ht => Nat.mul_pos ht (iter_pos f_pos _ 2 (by decide))) _ j hj

private theorem d_pos (a : Nat) (ha : 0 < a) : 0 < d a :=
  iter_pos (fun t ht => Nat.lt_trans ht (h_grows t ht)) _ a ha

private theorem S_on_L (j : Nat) (hj : 0 < j) :
    Conv (S ◇ block L j) (block L (p j)) :=
  (Conv.ofRed (branch_apply L _ (fun _ => rfl))).trans
    (((spine j hj).left _).trans ((Conv.ofRed (church_apply _ _ _)).trans
      (orbit L (block L) g Lblock _ j)))

private theorem power (a : Nat) (ha : 0 < a) :
    Conv (nest S a L) (block L (iter p (a-1) k3)) := by
  have sl : Conv (S ◇ L) (block L k3) :=
    (Conv.ofRed (branch_apply L _ (fun _ => rfl))).trans triple
  have hl := (run S_on_L p_pos (a-1) k3
    (Nat.lt_of_lt_of_le (by decide : 0 < 16) k3_large)).1
  have eq := liftNest S (a-1) sl
  have hx : nest S a L = nest S (a-1) (S ◇ L) := by
    conv => lhs; arg 2; rw [← Nat.sub_add_cancel ha]
    rw [nest_add]
    rfl
  rw [hx]
  exact eq.trans hl

private theorem S_on_S (a : Nat) (ha : 0 < a) :
    Conv (S ◇ block S a) (block S (d a)) :=
  (Conv.ofRed (branch_apply L _ (fun _ => rfl))).trans
    ((((Conv.ofRed (church_apply a S L)).trans (power a ha)).left _).trans
      ((Conv.ofRed (church_apply _ _ _)).trans (orbit L (block S) h Sblock _ a)))

theorem numerical : Conv program (block S index) := by
  have root : Conv program (p46 ◇ S) :=
    ⟨S ◇ S ◇ S, .step (.root _ _) (.refl _), .step (.fn (.root _ _)) (.refl _)⟩
  exact root.trans ((square_program.left S).trans
    (((Conv.ofRed (church_apply e S S)).trans (liftNest S e (Conv.ofRed S1).symm)).trans
      (run S_on_S d_pos e 1 (by decide)).1))

-- Keep the exponent symbolic while simplifying the size of L.
private theorem result_at {n : Nat} (h : Conv program (block S n)) :
    Scores program (32*2^n-28) := by
  obtain ⟨r, hn, hs⟩ := tree_result L n (fun _ => rfl) rfl normal_L
  have result : Result program (lam (tree L n)) (32*2^n-28) :=
    ⟨h.finish r hn, hn, hs⟩
  exact result.scores

theorem scores : Scores program score := by
  exact result_at numerical

private theorem pred_rank : Dom (fun n => n-1) 0 :=
  fun n t nt ht => Nat.le_trans (Nat.sub_le n 1) (identity n t nt ht)

private theorem p_rank : Dom p 24 :=
  rank_g.loop (rank_g.loop pred_rank (small 16 (by decide))) identity

private theorem d_rank : Dom d 31 :=
  rank_h.loop (p_rank.loop pred_rank rank_k3) identity

private theorem index_rank : Dom (fun _ => index) 36 :=
  d_rank.loop rank_e (small 1 (by decide))

private theorem bound_score_at {m : Nat} (hm : Dom (fun _ => m) 36) :
    Dom (fun _ => 32*2^m-28) 42 :=
  fun n t nt ht => Nat.le_trans (Nat.sub_le _ _)
    (((small 32 (by decide)).mul ((small 2 (by decide)).pow hm)) n t nt ht)

private theorem score_rank : Dom (fun _ => score) 42 := by
  exact bound_score_at index_rank

private theorem tower_rank : Dom (fun _ => J score) 44 :=
  ((small 2 (by decide)).pow identity).loop score_rank score_rank

theorem tower_bound : J score < G 32768 2 :=
  Nat.lt_of_le_of_lt (tower_rank 2 2 (Nat.le_refl _) (Nat.le_refl _))
    (Nat.lt_of_lt_of_le (G_index 44 (Nat.le_refl 2))
      (levels (by decide) (Nat.le_refl 2)))

theorem score_bound : score < G 32768 2 :=
  Nat.lt_of_le_of_lt (score_rank 2 2 (Nat.le_refl _) (Nat.le_refl _))
    (Nat.lt_of_lt_of_le (G_index 42 (Nat.le_refl 2))
      (levels (by decide) (Nat.le_refl 2)))

theorem witness {v : Term} (hn : Normal v) (hr : Red program v) :
    (Scan.enc v).length < G 32768 2 ∧ J (Scan.enc v).length < G 32768 2 := by
  rw [scores.2 _ hr hn]
  exact ⟨score_bound, tower_bound⟩

#print axioms scores
#print axioms witness
end Period.Triple
