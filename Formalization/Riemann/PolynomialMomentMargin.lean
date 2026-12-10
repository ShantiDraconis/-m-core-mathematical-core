import Mathlib
namespace MCore.RH.PolynomialMomentMargin
theorem margin_identity (a b c d : ℝ) (hb : b ≠ 0) (hc : c ≠ 0) :
    (15 + (a*c/b^2)*(3*(b*d/c^2)-10))*(b^2*c) =
    15*b^2*c+3*a*b*d-10*a*c^2 := by
  field_simp
  <;> ring
theorem margin_iff (a b c d : ℝ) (hb : 0 < b) (hc : 0 < c) :
    0 < 15 + (a*c/b^2)*(3*(b*d/c^2)-10) ↔
    0 < 15*b^2*c+3*a*b*d-10*a*c^2 := by
  rw [← margin_identity a b c d hb.ne' hc.ne']
  exact (mul_pos_iff_of_pos_right (mul_pos (sq_pos_of_pos hb) hc)).symm
end MCore.RH.PolynomialMomentMargin
