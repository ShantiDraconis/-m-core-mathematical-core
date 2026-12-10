import Mathlib
namespace MCore.RH.SU187
theorem pair_identity (d v b : ℝ)
    (h₁ : d^2+(v-b)^2 ≠ 0) (h₂ : d^2+(v+b)^2 ≠ 0) :
    (v-b)/(d^2+(v-b)^2)+(v+b)/(d^2+(v+b)^2) =
    2*v*(d^2+v^2-b^2)/((d^2+(v-b)^2)*(d^2+(v+b)^2)) := by
  field_simp
  <;> ring
theorem disk_bound (δ γ : ℝ) (h : δ^2 ≤ 1/4) :
    δ^2-γ^2+|2*δ*γ| ≤ 1/2 := by
  rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2)]
  nlinarith [sq_nonneg (|γ|-|δ|), sq_abs γ, sq_abs δ]
theorem regional_numerator (u a b v : ℝ)
    (hu : 1/2 ≤ u) (ha : a+|b| ≤ 1/2) (hv : 0 < v) :
    0 < 2*v*((u-a)^2+v^2-b^2) := by
  have hd : |b| ≤ u-a := by linarith
  have hp : 0 ≤ u-a := le_trans (abs_nonneg b) hd
  have hs : b^2 ≤ (u-a)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hd) (add_nonneg hp (abs_nonneg b)), sq_abs b]
  exact mul_pos (by positivity) (by nlinarith [sq_pos_of_pos hv])
end MCore.RH.SU187
#print axioms MCore.RH.SU187.pair_identity
#print axioms MCore.RH.SU187.disk_bound
#print axioms MCore.RH.SU187.regional_numerator
