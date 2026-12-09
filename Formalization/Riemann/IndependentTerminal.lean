import ATK.Reformulacoes

namespace MCore.RH.IndependentTerminal

def UniversalCertificates : Prop :=
  ∀ j : ℕ, ∃ N : ℕ, ∃ c : Fin N → ℝ,
    ATK.Conditional.Riemann.residualSq N c ≤ (1 / 2 : ℝ) ^ j

theorem producer_iff_classical : UniversalCertificates ↔ _root_.RiemannHypothesis :=
  ATK.Reformulacoes.rh_iff_certificados.symm

theorem transport (h : UniversalCertificates) : _root_.RiemannHypothesis :=
  producer_iff_classical.mp h

end MCore.RH.IndependentTerminal

#print axioms MCore.RH.IndependentTerminal.producer_iff_classical
#print axioms MCore.RH.IndependentTerminal.transport

-- The independent terminal declaration is intentionally absent until a proof
-- of UniversalCertificates is supplied without nonstandard axioms.
-- Required final declaration: theorem final_root : _root_.RiemannHypothesis
-- Audit the declaration itself and all transitive axioms.
