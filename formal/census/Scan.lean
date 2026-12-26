import BLC.Decide

namespace Scan
open BLC BLC.Term

/-- 0 all terms, 1 possible head operator, 2 only applications with a head redex. -/
def visit {α : Type} : Nat → Nat → Nat → Nat → (Term → α → α) → α → α
  | 0, _, _, _, _, z => z
  | g+1, n, d, mode, k, z =>
    let z := if mode == 0 && 2 ≤ n && n - 2 < d then k (var (n-2)) z else z
    let z := if mode < 2 && 4 ≤ n then
        visit g (n-2) (d+1) 0 (fun b => k (lam b)) z else z
    (List.range (n-5)).foldl (fun acc i =>
      visit g (i+2) d (min mode 1) (fun f a =>
        visit g (n-4-i) d 0 (fun x c =>
          if shrinks f x then c else k (app f x) c) a) acc) z

def room : Term → Nat → Option Nat
  | _, 0 => none
  | var _, n+1 => some n
  | lam b, n+1 => room b n
  | app f a, n+1 => (room f n).bind (room a)

def quick : Nat → Term → Bool
  | 0, _ => false
  | fuel+1, t =>
    match hs t with
    | some u => (room u 160).isSome && quick fuel u
    | none =>
      match t with
      | var _ => true
      | lam b => quick fuel b
      | app f x => quick fuel f && quick fuel x

def close : Nat → Term → Term
  | 0, t => t
  | d+1, t => lam (close d t)

def enc : Term → String
  | var i => String.ofList (List.replicate (i+1) '1') ++ "0"
  | lam t => "00" ++ enc t
  | app f x => "01" ++ enc f ++ enc x
end Scan
