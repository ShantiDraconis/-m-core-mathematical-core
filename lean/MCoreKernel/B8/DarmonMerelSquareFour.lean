import Mathlib.NumberTheory.FLT.Four

namespace MCoreKernel.B8

/-!
# B8, square case, exponents divisible by 4

The bridge B8 (Darmon–Merel) contains: for `n ≥ 4`, `aⁿ + bⁿ = c²` has no solution in positive
integers with `gcd(a, b) = 1`. When `4 ∣ n` the statement holds without the coprimality
hypothesis and follows from Fermat's theorem `x⁴ + y⁴ ≠ z²` (Mathlib `not_fermat_42`).

This is an unconditional fragment of B8. The general case needs modularity and is not
formalized here.
-/

/-- No positive `a, b` and exponent `n` with `4 ∣ n` satisfy `aⁿ + bⁿ = c²`. -/
theorem darmonMerel_sq_of_four_dvd {a b c n : ℕ} (ha : 0 < a) (hb : 0 < b) (hn : 4 ∣ n) :
    a ^ n + b ^ n ≠ c ^ 2 := by
  obtain ⟨k, rfl⟩ := hn
  intro h
  have hA : ((a : ℤ) ^ k) ≠ 0 := pow_ne_zero _ (by exact_mod_cast ha.ne')
  have hB : ((b : ℤ) ^ k) ≠ 0 := pow_ne_zero _ (by exact_mod_cast hb.ne')
  refine not_fermat_42 hA hB (c := (c : ℤ)) ?_
  have h' : (a : ℤ) ^ (4 * k) + (b : ℤ) ^ (4 * k) = (c : ℤ) ^ 2 := by exact_mod_cast h
  calc ((a : ℤ) ^ k) ^ 4 + ((b : ℤ) ^ k) ^ 4
      = (a : ℤ) ^ (4 * k) + (b : ℤ) ^ (4 * k) := by rw [← pow_mul, ← pow_mul, mul_comm k 4]
    _ = (c : ℤ) ^ 2 := h'

end MCoreKernel.B8
