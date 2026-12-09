import Mathlib

open scoped BigOperators

/-- The profiles in (1.21). The index `i` represents the paper's index `i + 1`.
Every entry is bounded by `k` because the entries sum to `k`. -/
def rosenzweigBellProfiles (n k : ℕ) : Finset (Fin (n - k + 1) → Fin (k + 1)) :=
  Finset.univ.filter fun j =>
    (∑ i, (j i).val) = k ∧ (∑ i, (i.val + 1) * (j i).val) = n

/-- The partial ordinary Bell polynomial of (1.20). -/
noncomputable def rosenzweigOrdinaryBell (n k : ℕ) (s : ℕ → ℚ) : ℚ :=
  ∑ j ∈ rosenzweigBellProfiles n k,
    ((k.factorial : ℚ) / ∏ i, ((j i).val.factorial : ℚ)) *
      ∏ i, s (i.val + 1) ^ (j i).val

/-- The Bell polynomial expression in Definition 1.1, equation (1.5). -/
noncomputable def rosenzweigBellValue (n : ℕ) (s : ℕ → ℚ) (t : ℚ) : ℚ :=
  ∑ k ∈ Finset.range (n + 1),
    ((-1 : ℚ) ^ k / (k.factorial : ℚ)) * rosenzweigOrdinaryBell n k s * t ^ k

/-- The sequence `S₁` of (1.8), with an integer exponent and `B₁ = -1/2`.
Bell profiles only use entries with positive index. -/
def rosenzweigBellSequence (k : ℕ) : ℚ :=
  (1 - (2 : ℚ) ^ ((1 : ℤ) - (k : ℤ))) * (2 * bernoulli k) / (k : ℚ)

/-- Rosenzweig–Stanfill Open Problem 1.3, arXiv:2606.04225v1, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m → rosenzweigBellValue (2 * m) rosenzweigBellSequence
    ((1 : ℚ) / 2 - (m : ℚ)) ≠ 0
