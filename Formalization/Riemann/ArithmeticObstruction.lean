import Mathlib

namespace MathematicalCore.Riemann

def arithmeticResidual (N m : ℕ) (a : ℕ → ℝ) : ℝ :=
  1 - ∑ k ∈ Finset.Icc 2 N, a k * ((m % k : ℕ) : ℝ) / (k : ℝ)

theorem residual_at_common_multiple (N m : ℕ) (a : ℕ → ℝ)
    (hm : ∀ k ∈ Finset.Icc 2 N, k ∣ m) :
    arithmeticResidual N m a = 1 := by
  unfold arithmeticResidual
  have hz : (∑ k ∈ Finset.Icc 2 N, a k * ((m % k : ℕ) : ℝ) / (k : ℝ)) = 0 := by
    apply Finset.sum_eq_zero
    intro k hk
    rw [Nat.mod_eq_zero_of_dvd (hm k hk)]
    simp
  rw [hz, sub_zero]

theorem positive_weight (m : ℕ) (hm : 0 < m) :
    0 < (1 : ℝ) / ((m : ℝ) * ((m : ℝ) + 1)) := by
  have h : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
  positivity

end MathematicalCore.Riemann

#print axioms MathematicalCore.Riemann.residual_at_common_multiple
#print axioms MathematicalCore.Riemann.positive_weight
