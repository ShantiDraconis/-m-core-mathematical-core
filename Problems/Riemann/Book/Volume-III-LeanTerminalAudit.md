# Lean Terminal Audit
Tiago Fagliari — Shanti Draconis

Research edition; open obligations are not certified.

---
## Papers/04-FinalRoot.md
# FINAL_ROOT: A Dependency-Explicit Terminal for the Riemann Hypothesis

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

The target is the standard Mathlib RiemannHypothesis. Paper I supplies a finite certificate protocol, Paper II an equivalent universal Hankel condition, Paper III a transport to the common coefficient producer. The terminal theorem is Producer -> RiemannHypothesis, already represented in UnconditionalProof.lean. To obtain an unconditional theorem one must supply a proof of Producer without RH or an equivalent unproved premise. The historical GlobalFinalRootAudit records conditional status. The terminal counter is 0/1, not 1/1. Acceptance requires compilation and inspection of transitive axioms of the unconditional theorem, not just of the conditional implication. No new build is claimed.

## UnconditionalProof.lean
```lean
import ATK.MCNFFalta
import ATK.MCNFParameterRecovery
import ATK.ClosedMathCEZ
import ATK.ClosedMathToro
import ATK.EspectroToro
import ATK.Projetores
import ATK.JensenTuran
import ATK.GramExato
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

/-- MCNF strict-cycle elimination for any covered bad configuration. -/
theorem eliminate_family {A : Type*} (bad : A → Prop) (d : A → ℝ)
    (positive : ∀ x, bad x → 0 < d x)
    (cycle : ∀ x, bad x → ∃ q : ℝ, q < 1 ∧ d x ≤ q * d x) :
    ∀ x, ¬ bad x := by
  intro x hx
  obtain ⟨q, hq, hc⟩ := cycle x hx
  have hz := ATK.MCNF.strict_cycle (le_of_lt (positive x hx)) hq hc
  exact (ne_of_gt (positive x hx)) hz

def externalEnergy (s : ℂ) : ℝ := (s.re - 1 / 2)^2

theorem externalEnergy_pos {s : ℂ} (hs : s ∈ ATK.CEZ.ZE) :
    0 < externalEnergy s := by
  have hn : s.re ≠ 1 / 2 := hs.2
  unfold externalEnergy
  exact sq_pos_of_ne_zero (sub_ne_zero.mpr hn)

def ExternalCycle : Prop :=
  ∀ s ∈ ATK.CEZ.ZE, ∃ q : ℝ, q < 1 ∧
    externalEnergy s ≤ q * externalEnergy s

theorem rh_of_externalCycle (h : ExternalCycle) : _root_.RiemannHypothesis := by
  apply ATK.CEZ.rh_iff_externa_vazia.mpr
  rw [Set.eq_empty_iff_forall_notMem]
  exact eliminate_family (fun s => s ∈ ATK.CEZ.ZE) externalEnergy
    (fun _ hs => externalEnergy_pos hs) h

theorem externalCycle_iff_rh : ExternalCycle ↔ _root_.RiemannHypothesis := by
  constructor
  · exact rh_of_externalCycle
  · intro h s hs
    have he := ATK.CEZ.rh_iff_externa_vazia.mp h
    rw [he] at hs
    exact False.elim hs

/-- A natural-valued descent on genuine external zeros suffices. -/
def ExternalDescent : Prop :=
  ∃ h : ATK.CEZ.ZE → ℕ, ∀ x, ∃ y, h y < h x

theorem rh_of_externalDescent (h : ExternalDescent) : _root_.RiemannHypothesis := by
  obtain ⟨rank, step⟩ := h
  have hempty := ATK.Projetores.descida rank step
  apply ATK.CEZ.rh_iff_externa_vazia.mpr
  rw [Set.eq_empty_iff_forall_notMem]
  intro s hs
  exact hempty.false ⟨s, hs⟩

theorem producer_of_mcnf_routes (h : ExternalCycle ∨ ExternalDescent) : Producer := by
  apply producer_iff_rh.mpr
  rcases h with hc | hd
  · exact rh_of_externalCycle hc
  · exact rh_of_externalDescent hd

def ThetaNegativeZeros : Prop :=
  ∀ x : ℂ, ATK.ClosedMath.Jensen.Theta x = 0 →
    x.im = 0 ∧ x.re < 0

theorem theta_iff_producer : ThetaNegativeZeros ↔ Producer :=
  ATK.ClosedMath.Jensen.rh_iff_Theta.symm.trans producer_iff_rh.symm

theorem producer_of_theta (h : ThetaNegativeZeros) : Producer :=
  theta_iff_producer.mp h

end MCore.RH.UnconditionalProof

#print axioms MCore.RH.UnconditionalProof.producer_iff_rh
#print axioms MCore.RH.UnconditionalProof.terminal_of_producer
#print axioms MCore.RH.UnconditionalProof.merge_alternative

#print axioms MCore.RH.UnconditionalProof.FINAL_ROOT_of_routes

#print axioms MCore.RH.UnconditionalProof.eliminate_family

#print axioms MCore.RH.UnconditionalProof.externalCycle_iff_rh

#print axioms MCore.RH.UnconditionalProof.rh_of_externalDescent
#print axioms MCore.RH.UnconditionalProof.producer_of_mcnf_routes

#print axioms MCore.RH.UnconditionalProof.theta_iff_producer

```

## CoupledMoment.lean
```lean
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

```

Audit requirement: compile exact sources, inspect transitive axioms, prove unconditional producer. No build performed in this revision.


---
# SU174–SU180 — Terminal chain and exact remaining obligation
Tiago Fagliari — Shanti Draconis

SU174. F(w)=xi(1/2+sqrt(w)) is entire of order 1/2 and F(0)>0. Its genus-zero product over zeros lambda counted with multiplicity gives F'/F=sum 1/(w-lambda). The sum of reciprocal absolute zeros converges. Set x_lambda=-1/(4 lambda). SU172 implies |x_lambda|<1. Expansion near zero gives b_j=4 sum x_lambda^(j+1), hence h_jk=4 sum x_lambda^(j+1)(1-x_lambda)^k. Absolute convergence for each fixed j,k follows from summability of |x_lambda|. Conjugation makes these sums real, not necessarily nonnegative.

SU175. Exact obstruction to the universal inequalities: if h_jk>=0 for every j,k, Hausdorff gives a finite positive measure on [0,1] with moments b_j. Its transform G(z)=int (1-zx)^(-1) dmu is analytic on C\[1,infinity). Locally G=F'(-z/4)/F(-z/4). Meromorphic uniqueness excludes every pole off [1,infinity); logarithmic derivative poles cannot cancel because their residues are nonzero. Thus every lambda is negative real. Conversely under RH the spectral formula supplies positive weights 4 x_lambda and h_jk>=0. This is an exact equivalence, not a proof of positivity.

SU176. Under the universal inequalities, the positive spectral measure has infinite support (infinitely many distinct xi zeros). Andreief yields strict positivity of every shifted Hankel determinant.

SU177. SU155 yields RH from this positivity. SU178. ATK.Reformulacoes.rh_iff_certificados transports RH into the universal coefficient Producer. SU179. ATK terminal_of_producer transports that producer to standard Mathlib RiemannHypothesis. SU180. Audit the unconditional theorem only after an independent proof of h_jk>=0 or another independent producer is supplied. No new Lean compilation performed.

The chain is complete as a conditional argument. The sole substantive premise in this route is universal nonnegativity of the spectral sums SU174. FINAL_ROOT remains 0/1. No finite tests or formal transports establish that premise.
