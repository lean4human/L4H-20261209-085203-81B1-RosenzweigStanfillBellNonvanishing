-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.ArithSums.LogLaplacianBellNonvanishing

open scoped BigOperators
open D5.S3.ArithSums.LogLaplacianBellNonvanishing (BellProfile bellOrdinary pBell S1 result)

private theorem rosenzweigOrdinaryBell_eq (n k : ℕ) (s : ℕ → ℚ) :
    rosenzweigOrdinaryBell n k s = bellOrdinary n k s := by
  classical
  let profilesEquiv :
      {j : Fin (n - k + 1) → Fin (k + 1) // j ∈ rosenzweigBellProfiles n k} ≃
        BellProfile n k :=
    { toFun := fun j => ⟨fun i => (j.val i).val, (Finset.mem_filter.mp j.property).2⟩
      invFun := fun r => ⟨fun i => ⟨r.val i, by
        have entry_le : r.val i ≤ ∑ j, r.val j :=
          Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
        rw [r.property.1] at entry_le
        omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, r.property⟩⟩
      left_inv := by
        intro j
        apply Subtype.ext
        funext i
        apply Fin.ext
        rfl
      right_inv := by
        intro r
        apply Subtype.ext
        rfl }
  unfold rosenzweigOrdinaryBell bellOrdinary
  rw [← Finset.sum_coe_sort]
  refine @Fintype.sum_equiv _ _ _ _ _ _ profilesEquiv _ _ ?_
  intro j
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm
  have sequence_eq : rosenzweigBellSequence = S1 := rfl
  have value_eq : rosenzweigBellValue (2 * m) rosenzweigBellSequence
      ((1 : ℚ) / 2 - (m : ℚ)) = pBell (2 * m) S1 ((1 : ℚ) / 2 - (m : ℚ)) := by
    simp only [rosenzweigBellValue, pBell, rosenzweigOrdinaryBell_eq, sequence_eq]
  rw [value_eq]
  exact result m hm
