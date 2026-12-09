import Mathlib

namespace MathematicalCore.Riemann

/-- Scalar quadratic minimization underlying the orthogonal block update. -/
theorem block_complete_square (D b h x : ℝ) (hh : 0 < h) :
    D - 2*b*x + h*x^2 = D - b^2/h + h*(x-b/h)^2 := by
  field_simp [ne_of_gt hh]
  <;> ring

theorem block_gain (D b h : ℝ) (hh : 0 < h) :
    D - 2*b*(b/h) + h*(b/h)^2 = D - b^2/h := by
  rw [block_complete_square D b h (b/h) hh]
  ring

theorem block_contraction (D E b h C q : ℝ)
    (hh : 0 < h) (hC : 0 < C) (hhC : h ≤ C)
    (hgain : E ≤ D - b^2/h)
    (hcorr : q*D*C ≤ b^2) :
    E ≤ (1-q)*D := by
  have hle : b^2/C ≤ b^2/h := by
    apply (div_le_div_iff₀ hC hh).2
    exact mul_le_mul_of_nonneg_left hhC (sq_nonneg b)
  have hq : q*D ≤ b^2/C := (le_div_iff₀ hC).2 hcorr
  linarith

end MathematicalCore.Riemann

#print axioms MathematicalCore.Riemann.block_complete_square
#print axioms MathematicalCore.Riemann.block_gain
#print axioms MathematicalCore.Riemann.block_contraction
