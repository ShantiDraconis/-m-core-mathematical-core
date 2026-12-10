import Mathlib
namespace MCore.RH.HankelQuotient
theorem quotient_iff (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) :
    b / a < c / b ↔ b ^ 2 < a * c := by
  rw [div_lt_div_iff₀ ha hb]
  rw [pow_two, mul_comm c a]
theorem next_positive (a b c d e : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hq : b / a < c / b) (hcond : e * d = a * c - b^2) :
    0 < e := by
  have hp := (quotient_iff a b c ha hb).mp hq
  by_contra hn
  have hn' : e ≤ 0 := le_of_not_gt hn
  have hm := mul_nonpos_of_nonpos_of_nonneg hn' hd.le
  linarith
end MCore.RH.HankelQuotient
#print axioms MCore.RH.HankelQuotient.next_positive
