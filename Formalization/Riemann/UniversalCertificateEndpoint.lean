import ATK.Reformulacoes

namespace MCore.RH.UniversalCertificateEndpoint

def UniversalCertificates : Prop :=
  ∀ j : ℕ, ∃ N : ℕ, ∃ c : Fin N → ℝ,
    ATK.Conditional.Riemann.residualSq N c ≤ (1 / 2 : ℝ) ^ j

theorem endpoint_iff : RiemannHypothesis ↔ UniversalCertificates :=
  ATK.Reformulacoes.rh_iff_certificados

theorem terminal (h : UniversalCertificates) : RiemannHypothesis :=
  endpoint_iff.mpr h

end MCore.RH.UniversalCertificateEndpoint

#print axioms MCore.RH.UniversalCertificateEndpoint.terminal

-- OPEN: construct UniversalCertificates without assuming RH.
-- Requires original ATK build environment; not compiled in this publication.
