import ATK.Reformulacoes

/-!
# Independent classical RH proof target
Tiago Fagliari / Shanti Draconis — M-Core.

This file consolidates the exact terminal obligation. It does not claim
a proof of RH. Historical routes: Gram, Bagchi, BCF, balanced Möbius,
weighted rates and compact zero exclusion. None supplies a verified
unconditional inhabitant of the obligation below.
-/

namespace MCore.RH.UnconditionalProof

def Producer : Prop :=
  ∀ j : ℕ, ∃ N : ℕ, ∃ c : Fin N → ℝ,
    ATK.Conditional.Riemann.residualSq N c ≤ (1 / 2 : ℝ) ^ j

theorem producer_iff_rh : Producer ↔ _root_.RiemannHypothesis :=
  ATK.Reformulacoes.rh_iff_certificados.symm

theorem terminal_of_producer (h : Producer) : _root_.RiemannHypothesis :=
  producer_iff_rh.mp h

-- Exact outstanding obligation: a theorem of type Producer with no
-- additional assumptions. No axiom, sorry, or admit is introduced.
-- A proof of this obligation must precede the independent final_root.
-- Historical evidence: Problems/Riemann/HistoricalProducerDAG.md.
-- Status: OPEN_MATH; this source has not been newly compiled.

end MCore.RH.UnconditionalProof

#print axioms MCore.RH.UnconditionalProof.producer_iff_rh
#print axioms MCore.RH.UnconditionalProof.terminal_of_producer
