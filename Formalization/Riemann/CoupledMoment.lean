import Mathlib
namespace MCore.RH.CoupledMoment
theorem margin_pos (R S : ℝ) (hR : 0 ≤ R) (hS : 1 ≤ S)
    (h : 7 * R < 15) : 0 < 15 + R * (3 * S - 10) := by
  have hp : 0 ≤ R * (S - 1) := mul_nonneg hR (sub_nonneg.mpr hS)
  nlinarith
theorem determinant_pos (M0 M1 M2 R S : ℝ)
    (h0 : 0 < M0) (h1 : 0 < M1) (h2 : 0 < M2)
    (hR : 0 ≤ R) (hS : 1 ≤ S) (h : 7 * R < 15) :
    0 < (M1^2 * M2 / (1440 * M0^3)) * (15 + R * (3*S-10)) := by
  exact mul_pos (by positivity) (margin_pos R S hR hS h)
end MCore.RH.CoupledMoment
#print axioms MCore.RH.CoupledMoment.determinant_pos
