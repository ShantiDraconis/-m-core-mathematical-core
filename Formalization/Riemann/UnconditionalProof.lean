import ATK.Reformulacoes
import ATK.RHTerminal
import ATK.ZeroClasses.Unilateral
import ATK.ZeroClasses.PontesRH

/-!
# Unified independent RH endpoint
All historical routes are alternatives, not additional obligations.
Gram certificates, compact Euler–Maclaurin exclusion, height induction,
and unilateral Mertens bounds converge on the classical proposition.
The sole canonical outstanding obligation is Producer.
No independent inhabitant is established here.
-/
namespace MCore.RH.UnconditionalProof

def Producer : Prop :=
  ∀ j : ℕ, ∃ N : ℕ, ∃ c : Fin N → ℝ,
    ATK.Conditional.Riemann.residualSq N c ≤ (1 / 2 : ℝ) ^ j

theorem producer_iff_rh : Producer ↔ _root_.RiemannHypothesis :=
  ATK.Reformulacoes.rh_iff_certificados.symm

theorem terminal_of_producer (h : Producer) : _root_.RiemannHypothesis :=
  producer_iff_rh.mp h

theorem merge_alternative (P : Prop) (transport : P → _root_.RiemannHypothesis)
    (h : P) : Producer :=
  producer_iff_rh.mpr (transport h)

-- Recovered concrete transports:
-- ATK.RHTerminal.rh_iff_criterioEM / rh_iff_delta (check namespace).
-- ATK.ZeroClasses.PontesRH.passo_iff_rh
-- ATK.ZeroClasses.Unilateral.rh_of_mertens_le / rh_of_mertens_ge
-- Historical source snapshots in Recovered/Archive.
-- No proof of Producer, no independent final_root, no new kernel audit.
/-- Alternative routes are sufficient individually, not jointly. -/
theorem FINAL_ROOT_of_routes {P Q R S T U : Prop}
    (hp : P → _root_.RiemannHypothesis)
    (hq : Q → _root_.RiemannHypothesis)
    (hr : R → _root_.RiemannHypothesis)
    (hs : S → _root_.RiemannHypothesis)
    (ht : T → _root_.RiemannHypothesis)
    (hu : U → _root_.RiemannHypothesis)
    (h : P ∨ Q ∨ R ∨ S ∨ T ∨ U) : _root_.RiemannHypothesis := by
  rcases h with h | h | h | h | h | h
  · exact hp h
  · exact hq h
  · exact hr h
  · exact hs h
  · exact ht h
  · exact hu h

end MCore.RH.UnconditionalProof

#print axioms MCore.RH.UnconditionalProof.producer_iff_rh
#print axioms MCore.RH.UnconditionalProof.terminal_of_producer
#print axioms MCore.RH.UnconditionalProof.merge_alternative

#print axioms MCore.RH.UnconditionalProof.FINAL_ROOT_of_routes
