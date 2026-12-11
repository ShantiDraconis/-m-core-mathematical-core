import ATK.Terminal.RH
import ATK.ZeroClasses.LindelofRH
import ATK.ZeroClasses.LittlewoodMontagem
import ATK.ZeroClasses.LittlewoodPi
import ATK.ZeroClasses.PrimosCurtos
import ATK.ZeroClasses.PsiLog2
import ATK.ZeroClasses.Abscissa
import ATK.JensenPolya
import ATK.Lemas.RH.Reciproca
import ATK.BridgeReduction

/-!
# RH inheritance, second batch

NOT COMPILED. Build against M-Core `main` (`52eb8aa`, Lean 4.35.0, Mathlib `56a00585`, with
`lsernau/grh-lean@72fead10`) before citing any of this as certified.

`ATK.Terminal.RH.terminal : RiemannHypothesis` comes from the external proof. Every theorem in M-Core
of the form `RiemannHypothesis → P` therefore gives `P` with no hypothesis. `ATK.HerancaRH` already
does this for 19 corollaries and 98 equivalences. This file discharges the RH hypothesis of the
consequences that `ATK.HerancaRH` does not cover.

Class: consequence. No new mathematics; the credit for RH belongs to the external proof.

What does not follow: the R01 rate `D_N ≤ K / log(N + 2)` (stronger than RH), and the lines
Navier–Stokes, P vs NP, Hodge, BSD and Yang–Mills. For Beal, the faithful closure now reduces
exactly to O2 (`verdeFiel_iff_O2`).
-/

set_option autoImplicit false

namespace MCore.RH.Inheritance

open Filter Topology
open scoped Real

/-- The external proof of RH, through the M-Core gate. -/
theorem rh : RiemannHypothesis := ATK.Terminal.RH.terminal

/-- Lindelöf hypothesis: `|ζ(1/2 + it)| ≤ C (1 + |t|)^ε` for every `ε > 0`. -/
theorem lindelof : ATK.ZeroClasses.LindelofRH.Lindelof :=
  ATK.ZeroClasses.LindelofRH.lindelof_of_RH rh

/-- von Koch with `log² x`: `|ψ(x) − x| ≤ K √x log² x` for `x ≥ 100`. -/
theorem psi_vonKoch :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x : ℝ, 100 ≤ x → |Chebyshev.psi x - x| ≤ K * Real.sqrt x * Real.log x ^ 2 :=
  ATK.ZeroClasses.Koch.psi_RH_log2 rh

/-- `|θ(x) − x| ≤ K √x log² x` for `x ≥ 2`. -/
theorem theta_vonKoch :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x : ℝ, 2 ≤ x →
      |Chebyshev.theta x - x| ≤ K * Real.sqrt x * Real.log x ^ 2 :=
  ATK.ZeroClasses.Koch.theta_RH_log2 rh

/-- `|π(x) − Li(x)| ≤ K √x log x` for `x ≥ 2`. -/
theorem pi_vonKoch : ATK.ZeroClasses.Koch.PiLog :=
  ATK.ZeroClasses.Koch.pi_RH_log rh

/-- Littlewood (1914): `ψ(x) − x = Ω±(√x log log log x)`. -/
theorem psi_littlewood :
    ∃ c : ℝ, 0 < c ∧
      (∀ X : ℝ, ∃ x : ℝ, X ≤ x ∧
        Chebyshev.psi x - x ≤ -(c * √x * Real.log (Real.log (Real.log x)))) ∧
      (∀ X : ℝ, ∃ x : ℝ, X ≤ x ∧
        c * √x * Real.log (Real.log (Real.log x)) ≤ Chebyshev.psi x - x) :=
  ATK.ZeroClasses.LittlewoodMontagem.littlewood_RH rh

/-- Littlewood (1914): `π(x) − Li(x) = Ω±(√x log log log x / log x)`. -/
theorem pi_littlewood :
    ∃ c : ℝ, 0 < c ∧
      (∀ X : ℝ, ∃ x : ℝ, X ≤ x ∧ (Nat.primeCounting ⌊x⌋₊ : ℝ) - ATK.ZeroClasses.PiLi.Li x ≤
        -(c * √x * Real.log (Real.log (Real.log x)) / Real.log x)) ∧
      (∀ X : ℝ, ∃ x : ℝ, X ≤ x ∧ c * √x * Real.log (Real.log (Real.log x)) / Real.log x ≤
        (Nat.primeCounting ⌊x⌋₊ : ℝ) - ATK.ZeroClasses.PiLi.Li x) :=
  ATK.ZeroClasses.LittlewoodPi.pi_littlewood_RH rh

/-- `π(x) − Li(x)` changes sign beyond every `X`. -/
theorem pi_sign_change (X : ℝ) :
    (∃ x : ℝ, X ≤ x ∧ (Nat.primeCounting ⌊x⌋₊ : ℝ) - ATK.ZeroClasses.PiLi.Li x < 0) ∧
      (∃ x : ℝ, X ≤ x ∧ 0 < (Nat.primeCounting ⌊x⌋₊ : ℝ) - ATK.ZeroClasses.PiLi.Li x) :=
  ATK.ZeroClasses.LittlewoodPi.pi_troca_sinal_RH rh X

/-- Primes in short intervals: a prime in `(x, x + C √x log³ x]` for `x ≥ X₀`. -/
theorem prime_short_interval :
    ∃ C X₀ : ℝ, ∀ x : ℝ, X₀ ≤ x →
      ∃ p : ℕ, p.Prime ∧ x < p ∧ (p : ℝ) ≤ x + C * √x * Real.log x ^ 3 :=
  ATK.ZeroClasses.PrimosCurtos.primo_curto_RH rh

/-- `Σ μ(n) n^{−s}` converges to `1/ζ(s)` for `Re s > 1/2`, `s ≠ 1`. -/
theorem mobius_series {s : ℂ} (hs : 1 / 2 < s.re) (hs1 : s ≠ 1) :
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.range (N + 1),
      LSeries.term ATK.ZeroClasses.LittlewoodMu.mu s n) atTop (𝓝 (riemannZeta s)⁻¹) :=
  ATK.ZeroClasses.Abscissa.mu_tendsto_inv_zeta rh hs hs1

/-- Turán inequalities for the Taylor coefficients of `Ξ`. -/
theorem turan (n : ℕ) :
    ATK.JensenPolya.γXi n * ATK.JensenPolya.γXi (n + 2) ≤ ATK.JensenPolya.γXi (n + 1) ^ 2 :=
  ATK.JensenPolya.turan_de_rh rh n

/-- Residual of the Nyman–Beurling approximation below every `ε > 0`. -/
theorem residual_below : ATK.Lemas.RH.CotaResidual :=
  ATK.Lemas.RH.cotaResidual_of_rh rh

/-- The faithful closure `RH ∧ Beal` is now equivalent to the Beal producer O2 alone. -/
theorem verdeFiel_iff_O2 :
    ATK.ClosedMath.ClosedMathFaithful ↔ ATK.BealFermatDescent.ExclusaoResidualDescida :=
  ATK.BridgeReduction.closedMathFaithful_iff.trans ⟨fun h => h.2, fun h => ⟨rh, h⟩⟩

end MCore.RH.Inheritance

#print axioms MCore.RH.Inheritance.lindelof
#print axioms MCore.RH.Inheritance.psi_littlewood
#print axioms MCore.RH.Inheritance.prime_short_interval
#print axioms MCore.RH.Inheritance.verdeFiel_iff_O2
