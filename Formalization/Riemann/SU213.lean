import Mathlib

namespace MCore.RH.SU213

theorem block_dissipation
    (D : ℕ → ℝ) (L q : ℝ)
    (hL : 0 ≤ L) (hq : 0 < q)
    (hD : ∀ n, L ≤ D n)
    (hlim : Filter.Tendsto D Filter.atTop (nhds L))
    (hblock : ∀ n, 0 < D n → ∃ m > n, D m ≤ (1-q)*D n) :
    L = 0 := by
  by_contra hn
  have hp : 0 < L := lt_of_le_of_ne hL (Ne.symm hn)
  have he : 0 < q * L / 2 := by positivity
  have hev : ∀ᶠ n in Filter.atTop, D n < L + q * L / 2 :=
    hlim.eventually (gt_mem_nhds (by linarith))
  obtain ⟨n, hn'⟩ := Filter.eventually_atTop.1 hev
  obtain ⟨m, hm, hc⟩ := hblock n (lt_of_lt_of_le hp (hD n))
  have hg : L ≤ D m := hD m
  have hd : D n < L + q * L / 2 := hn' n le_rfl
  have hmul := mul_le_mul_of_nonneg_left (hD n) hq.le
  nlinarith

end MCore.RH.SU213
#print axioms MCore.RH.SU213.block_dissipation
