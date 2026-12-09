import Mathlib

open Filter Topology

namespace MCore.RH.ProducerChain

theorem energy_to_terminal {D E : ℕ → ℝ} {Terminal : Prop}
    (hD : ∀ n, 0 ≤ D n)
    (hbound : ∀ n, D n ≤ E n)
    (hvanish : Tendsto E atTop (𝓝 0))
    (hbridge : Tendsto D atTop (𝓝 0) → Terminal) :
    Terminal := by
  apply hbridge
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le
    tendsto_const_nhds hvanish hD hbound

end MCore.RH.ProducerChain

#print axioms MCore.RH.ProducerChain.energy_to_terminal
