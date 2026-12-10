import Mathlib.Data.List.Count
import Mathlib.Data.List.Nodup

def wishpool_target_prop : Prop :=
  let rec freeFrom : ℕ → List ℕ → ℕ → ℕ
    | 0, _, s => s
    | (f + 1), occ, s => if s ∈ occ then freeFrom f occ (s + 1) else s
  let occBound (occ : List ℕ) (p : ℕ) : ℕ := occ.foldr max p
  let firstFree (occ : List ℕ) (p : ℕ) : ℕ := freeFrom (occBound occ p + 1) occ p
  let rec parkAux : List ℕ → List ℕ → List ℕ
    | [], _ => []
    | (p :: ps), occ => firstFree occ p :: parkAux ps (firstFree occ p :: occ)
  let spots (w : List ℕ) : List ℕ := parkAux w []
  let dis (w : List ℕ) : List ℕ := List.zipWith (fun s p => s - p) (spots w) w
  let displaced (w : List ℕ) : ℕ := (dis w).countP (fun d => d != 0)
  let IsStirling (n : ℕ) (w : List ℕ) : Prop :=
    w.length = 2 * n ∧
    (∀ v : ℕ, w.count v = if 1 ≤ v ∧ v ≤ n then 2 else 0) ∧
    ∀ v u : ℕ, u ≤ v → ¬ List.Sublist [v, u, v] w
  ∀ n : ℕ, 1 ≤ n → ∀ i : ℕ, n ≤ i → i ≤ 2 * n - 1 →
    ∃ w : List ℕ, IsStirling n w ∧ displaced w = i
