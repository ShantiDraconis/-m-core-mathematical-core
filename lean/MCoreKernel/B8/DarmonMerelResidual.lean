import Mathlib.NumberTheory.FLT.Three
import MCoreKernel.B8.DarmonMerelSquareFour

namespace MCoreKernel.B8

/-!
# B8 (Darmon–Merel): exact reduction to the residual exponents

`DarmonMerelSq` and `DarmonMerelCube` are copied verbatim from
`ATK.BealDarmonMerel` (Formalization/Beal/Recovered/BealDarmonMerel.lean.txt, commit ccf1429).

Proved here without hypotheses:
- every exponent divisible by 4 in the square case (Mathlib `not_fermat_42`);
- every exponent divisible by 3 in the cube case (Mathlib `fermatLastTheoremThree`);
- hence each half of B8 is equivalent to its residual: the exponents not divisible by 4
  (square case) and not divisible by 3 (cube case).

This narrows B8. It does not prove it: the residual cases need Darmon–Merel (modularity).
-/

/-- Verbatim from `ATK.BealDarmonMerel.DarmonMerelSq`. -/
def DarmonMerelSq : Prop :=
  ∀ n A B C : ℕ, 4 ≤ n → 0 < A → 0 < B → Nat.Coprime A B → A ^ n + B ^ n ≠ C ^ 2

/-- Verbatim from `ATK.BealDarmonMerel.DarmonMerelCube`. -/
def DarmonMerelCube : Prop :=
  ∀ n A B C : ℕ, 3 ≤ n → 0 < A → 0 < B → Nat.Coprime A B → A ^ n + B ^ n ≠ C ^ 3

/-- Square case restricted to exponents not divisible by 4. -/
def DarmonMerelSqResidual : Prop :=
  ∀ n A B C : ℕ, 4 ≤ n → ¬ 4 ∣ n → 0 < A → 0 < B → Nat.Coprime A B → A ^ n + B ^ n ≠ C ^ 2

/-- Cube case restricted to exponents not divisible by 3. -/
def DarmonMerelCubeResidual : Prop :=
  ∀ n A B C : ℕ, 3 ≤ n → ¬ 3 ∣ n → 0 < A → 0 < B → Nat.Coprime A B → A ^ n + B ^ n ≠ C ^ 3

/-- No positive `A, B` and exponent `n` with `3 ∣ n` satisfy `Aⁿ + Bⁿ = C³` (from FLT for 3). -/
theorem darmonMerel_cube_of_three_dvd {A B C n : ℕ} (hA : 0 < A) (hB : 0 < B) (hn : 3 ∣ n) :
    A ^ n + B ^ n ≠ C ^ 3 := by
  obtain ⟨k, rfl⟩ := hn
  intro h
  have hC : C ≠ 0 := by
    rintro rfl
    have h1 : 0 < A ^ (3 * k) + B ^ (3 * k) := by positivity
    rw [h] at h1
    simp at h1
  apply fermatLastTheoremThree (A ^ k) (B ^ k) C (pow_ne_zero _ hA.ne') (pow_ne_zero _ hB.ne') hC
  rw [← pow_mul, ← pow_mul, mul_comm k 3]
  exact h

/-- The square half of B8 is exactly its residual. -/
theorem darmonMerelSq_iff_residual : DarmonMerelSq ↔ DarmonMerelSqResidual := by
  constructor
  · intro h n A B C hn _ hA hB hAB
    exact h n A B C hn hA hB hAB
  · intro h n A B C hn hA hB hAB
    by_cases h4 : 4 ∣ n
    · exact darmonMerel_sq_of_four_dvd hA hB h4
    · exact h n A B C hn h4 hA hB hAB

/-- The cube half of B8 is exactly its residual. -/
theorem darmonMerelCube_iff_residual : DarmonMerelCube ↔ DarmonMerelCubeResidual := by
  constructor
  · intro h n A B C hn _ hA hB hAB
    exact h n A B C hn hA hB hAB
  · intro h n A B C hn hA hB hAB
    by_cases h3 : 3 ∣ n
    · exact darmonMerel_cube_of_three_dvd hA hB h3
    · exact h n A B C hn h3 hA hB hAB

end MCoreKernel.B8
