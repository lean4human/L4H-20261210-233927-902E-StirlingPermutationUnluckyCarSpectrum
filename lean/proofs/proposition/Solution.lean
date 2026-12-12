-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.StirlingLuckyDisplacementSpectrum

open D5.S3.Combinatorics.StirlingLuckyDisplacementSpectrum in
private theorem target_freeFrom_eq (fuel : ℕ) (occ : List ℕ) (s : ℕ) :
    wishpool_target_prop.freeFrom fuel occ s = freeFrom fuel occ s := by
  induction fuel generalizing s with
  | zero => simp only [wishpool_target_prop.freeFrom, freeFrom]
  | succ fuel ih =>
      by_cases hs : s ∈ occ
      · simpa only [wishpool_target_prop.freeFrom, freeFrom, if_pos hs] using ih (s + 1)
      · simp only [wishpool_target_prop.freeFrom, freeFrom, if_neg hs]

open D5.S3.Combinatorics.StirlingLuckyDisplacementSpectrum in
theorem wishpool_solution : wishpool_target_prop := by
  simp only [wishpool_target_prop]
  intro n hn i hlo hhi
  obtain ⟨w, hw, hd⟩ := result n hn i hlo hhi
  refine ⟨w, ?_, ?_⟩
  · simpa only [IsStirling] using hw
  · simp only [displaced, dis, spots] at hd
    refine Eq.trans ?_ hd
    apply congrArg (fun parked : List ℕ =>
      (List.zipWith (fun s p => s - p) parked w).countP (fun d => d != 0))
    -- After transporting the displacement count, compare parking from any occupancy.
    clear hw hd
    generalize ([] : List ℕ) = occ
    induction w generalizing occ with
    | nil => simp only [wishpool_target_prop.parkAux, parkAux]
    | cons p ps ih =>
        simp only [wishpool_target_prop.parkAux, parkAux, firstFree, occBound] <;>
          rw [target_freeFrom_eq (occ.foldr max p + 1) occ p, ih]
