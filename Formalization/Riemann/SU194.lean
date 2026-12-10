import Mathlib
namespace MCore.RH.SU194
theorem tolerance_closure (d : ℝ)
    (h : ∀ n : ℕ, |d| ≤ 1 / (2 * (1 + (n : ℝ))^2)) : d = 0 := by
  by_contra hn
  have hp : 0 < |d| := abs_pos.mpr hn
  obtain ⟨n, hn'⟩ := exists_nat_gt (1 / |d|)
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg n
  have hd : 0 < 2 * (1 + (n : ℝ))^2 := by positivity
  have h1 := (div_lt_iff₀ hp).mp hn'
  have h2 := (le_div_iff₀ hd).mp (h n)
  have h3 : (n : ℝ) ≤ 2 * (1 + (n : ℝ))^2 := by nlinarith [sq_nonneg (n : ℝ)]
  have h4 := mul_le_mul_of_nonneg_left h3 (abs_nonneg d)
  nlinarith
end MCore.RH.SU194
#print axioms MCore.RH.SU194.tolerance_closure
