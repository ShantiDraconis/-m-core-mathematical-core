# G02 source bundle
Source ShantiDraconis/atk-riemann-public@fe83a2cc3b1106a0f0851c8844ef2e0bf25e29db
Not a terminal proof; hypotheses retained.

## RH/DampedMobius316Pressure.lean
Blob 77c65e7c0c138f07ab96d8571a2b9f357293e846
```lean
import MCore.RH.NB.ExplicitCoefficientProducer
import Mathlib.NumberTheory.ArithmeticFunction

namespace RH

open Filter Topology
open MCore.RH.NB
open MCore.RH.R0

/--
Explicit damped Möbius coefficient family selected by the finite-N audit.

For stage N and arithmetic index n+1:
  c_N(n) = -mu(n+1) * (1 - log(n+1)/log N)^(3/16)

The small stages N < 2 are set to zero only to avoid the log(1) denominator.
No convergence theorem is asserted here.
-/
noncomputable def dampedMobius316
    (N n : ℕ) : ℝ :=
  if 2 ≤ N then
    -(((ArithmeticFunction.moebius (n + 1) : ℤ) : ℝ)) *
      Real.rpow
        (1 - Real.log ((n + 1 : ℕ) : ℝ) / Real.log (N : ℝ))
        ((3 : ℝ) / 16)
  else
    0

/-- Literal L2 error sequence for the fixed alpha=3/16 candidate. -/
noncomputable def dampedMobius316Error (N : ℕ) : ℝ :=
  ‖concreteNBData.chi -
    concreteNBData.finiteCoefficientApproximant
      concreteGeneratorFamily dampedMobius316 N‖

/--
This is the exact kernel-pressure theorem for the selected explicit family:
only the genuine asymptotic L2 estimate is left as input.
-/
theorem DNLimit_eq_zero_of_dampedMobius316
    (hzero :
      Tendsto dampedMobius316Error atTop (nhds 0)) :
    concreteNBData.DNLimit concreteGeneratorFamily = 0 := by
  apply concreteDNLimit_eq_zero_of_coefficient_error_tendsto_zero
    dampedMobius316
  simpa [dampedMobius316Error] using hzero

#check dampedMobius316
#check dampedMobius316Error
#print axioms DNLimit_eq_zero_of_dampedMobius316

end RH

```

## MCore/RH/R0/ConcreteFinalProducer.lean
Blob 5f54498423b3f0e2ccadade00c086ebbbb34ddbb
```lean
import MCore.RH.NB.FinalExternal
import MCore.RH.NB.CoefficientEndpoint
import MCore.RH.R0.RhoConcrete
import MCore.RH.R0.ConcreteGramEndpoint

namespace MCore.RH.R0

open MCore.RH.NB
open MCore.RH.NB.Final

/-- Concrete final coefficient residual on the certified Báez--Duarte family. -/
def ConcreteCoefficientResidual : Prop :=
  ∀ epsilon : ℝ, 0 < epsilon ->
    ∃ N : ℕ, ∃ c : Fin N -> ℝ,
      ‖concreteNBData.chi -
        concreteNBData.coefficientApproximantAt concreteGeneratorFamily N c‖
        < epsilon

/-- The concrete coefficient residual is exactly enough to create FinalExternal. -/
theorem concreteCoefficientResidual_to_FinalExternal
    (h : ConcreteCoefficientResidual) :
    FinalExternalCertificate concreteNBData concreteGeneratorFamily := by
  apply (concreteNBData.DNToZero_iff_exists_coefficients
    concreteGeneratorFamily).2
  exact h

/-- Kernel-level concrete zero-defect final root. -/
theorem concreteCoefficientResidual_to_FINAL_ROOT
    (h : ConcreteCoefficientResidual) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily :=
  finalExternal_to_FINAL_ROOT concreteNBData concreteGeneratorFamily
    (concreteCoefficientResidual_to_FinalExternal h)

/-- Equivalent finite Gram scalar formulation with the concrete chi norm = 1. -/
def ConcreteGramResidual : Prop :=
  ∀ epsilon : ℝ, 0 < epsilon ->
    ∃ N : ℕ, ∃ c : Fin N -> ℝ,
      (∀ j : Fin N,
        (∑ i : Fin N,
          c i * concreteNBData.gramEntry concreteGeneratorFamily i j) =
          concreteNBData.targetEntry concreteGeneratorFamily j) ∧
      1 - (∑ i : Fin N,
        c i * concreteNBData.targetEntry concreteGeneratorFamily i) <
        epsilon ^ 2

theorem concreteGramResidual_to_FINAL_ROOT
    (h : ConcreteGramResidual) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily :=
  (concrete_DNLimit_eq_zero_iff_gram_scalar).2 h

#print axioms MCore.RH.R0.concreteCoefficientResidual_to_FinalExternal
#print axioms MCore.RH.R0.concreteCoefficientResidual_to_FINAL_ROOT
#print axioms MCore.RH.R0.concreteGramResidual_to_FINAL_ROOT

end MCore.RH.R0

```

## MCore/RH/R0/ConcreteGramEndpoint.lean
Blob 3422d15b8c6e6437fb22d33f7c5fa1faa6f3d744
```lean
import MCore.RH.R0.ChiNorm
import MCore.RH.NB.GramEndpoint

open scoped BigOperators

namespace MCore.RH.R0

open MCore.RH.NB

/--
Concrete terminal Gram formulation.

The canonical concrete zero-defect endpoint is equivalent to solving the
finite Gram normal equations at arbitrarily small reduced scalar defect
`1 - c^T b`. This introduces no new hypothesis.
-/
theorem concrete_DNLimit_eq_zero_iff_gram_scalar
    :
    concreteNBData.DNLimit concreteGeneratorFamily = 0 ↔
      ∀ ε : ℝ, 0 < ε →
        ∃ N : ℕ, ∃ c : Fin N → ℝ,
          (∀ j : Fin N,
            (∑ i : Fin N,
              c i *
                concreteNBData.gramEntry concreteGeneratorFamily i j) =
              concreteNBData.targetEntry concreteGeneratorFamily j) ∧
          1 -
              (∑ i : Fin N,
                c i *
                  concreteNBData.targetEntry concreteGeneratorFamily i) <
            ε ^ 2 := by
  simpa [concreteNBData_chi_norm] using
    (concreteNBData.DNLimit_eq_zero_iff_normal_equation_energy
      concreteGeneratorFamily)

#print axioms concrete_DNLimit_eq_zero_iff_gram_scalar

end MCore.RH.R0

```

## MCore/RH/R0/ConcreteLogMajorant.lean
Blob a03f3ba287496afa934e7be635bc8f0403361c73
```lean
import MCore.RH.NB.LogMajorantFinalProducer
import MCore.RH.R0.ConcreteFinalProducer

namespace MCore.RH.R0

open MCore.RH.NB
open MCore.RH.NB.Final

/-- Concrete logarithmic majorant target for the certified Báez--Duarte family.
    This fixes all generic parameters of LogMajorantCertificate. -/
abbrev ConcreteLogMajorantCertificate :=
  LogMajorantCertificate concreteNBData concreteGeneratorFamily

/-- The concrete logarithmic majorant certificate closes the concrete final root
    with no additional mathematical premise. -/
theorem concreteLogMajorant_to_FINAL_ROOT
    (h : ConcreteLogMajorantCertificate) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily :=
  FINAL_ROOT_of_logMajorant concreteNBData concreteGeneratorFamily h

/-- Expanded theorem form of the sole quantitative residue on this route. -/
theorem concrete_log_bound_closes_FINAL_ROOT
    (K : ℝ)
    (hK : 0 ≤ K)
    (hbound :
      ∀ N : ℕ,
        concreteNBData.DN concreteGeneratorFamily N ≤
          logMajorant K N) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily := by
  exact concreteLogMajorant_to_FINAL_ROOT
    { K := K
      hK := hK
      dn_le := hbound }

/-- Explicitly expose the concrete inequality in ordinary notation. -/
theorem concrete_log_bound_expanded_closes_FINAL_ROOT
    (K : ℝ)
    (hK : 0 ≤ K)
    (hbound :
      ∀ N : ℕ,
        concreteNBData.DN concreteGeneratorFamily N ≤
          K / Real.log ((N : ℝ) + 2)) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily := by
  apply concrete_log_bound_closes_FINAL_ROOT K hK
  intro N
  simpa [logMajorant] using hbound N

#print axioms MCore.RH.R0.concreteLogMajorant_to_FINAL_ROOT
#print axioms MCore.RH.R0.concrete_log_bound_closes_FINAL_ROOT
#print axioms MCore.RH.R0.concrete_log_bound_expanded_closes_FINAL_ROOT

end MCore.RH.R0

```

## MCore/RH/R0/ConcreteLogMajorantLaws.lean
Blob 30de280c595dc7472c6e738635770924ecefbc0c
```lean
import MCore.RH.R0.ConcreteLogMajorant

namespace MCore.RH.R0

open MCore.RH.NB
open MCore.RH.NB.Final

/-- The logarithmic majorant is monotone in its constant K for every finite N. -/
theorem logMajorant_mono_K
    {K K' : ℝ}
    (hKK' : K ≤ K')
    (N : ℕ) :
    logMajorant K N ≤ logMajorant K' N := by
  unfold logMajorant
  have hlog : 0 ≤ Real.log ((N : ℝ) + 2) := by
    have harg : (1 : ℝ) ≤ (N : ℝ) + 2 := by
      have hN : 0 ≤ (N : ℝ) := Nat.cast_nonneg N
      linarith
    exact Real.log_nonneg harg
  exact div_le_div_of_nonneg_right hKK' hlog

/-- Any valid concrete logarithmic certificate remains valid after increasing K. -/
def ConcreteLogMajorantCertificate.weakenK
    (h : ConcreteLogMajorantCertificate)
    (K' : ℝ)
    (hKK' : h.K ≤ K') :
    ConcreteLogMajorantCertificate where
  K := K'
  hK := le_trans h.hK hKK'
  dn_le := by
    intro N
    exact (h.dn_le N).trans (logMajorant_mono_K hKK' N)

/-- Upward closure of the concrete producer constants. -/
theorem concrete_log_bound_upward_closed
    (K K' : ℝ)
    (hK : 0 ≤ K)
    (hKK' : K ≤ K')
    (hbound :
      ∀ N : ℕ,
        concreteNBData.DN concreteGeneratorFamily N ≤
          logMajorant K N) :
    ∀ N : ℕ,
      concreteNBData.DN concreteGeneratorFamily N ≤
        logMajorant K' N := by
  intro N
  exact (hbound N).trans (logMajorant_mono_K hKK' N)

/-- A larger admissible K still closes the exact same final root. -/
theorem concrete_log_bound_weakenK_closes_FINAL_ROOT
    (K K' : ℝ)
    (hK : 0 ≤ K)
    (hKK' : K ≤ K')
    (hbound :
      ∀ N : ℕ,
        concreteNBData.DN concreteGeneratorFamily N ≤
          logMajorant K N) :
    FINAL_ROOT concreteNBData concreteGeneratorFamily := by
  exact concrete_log_bound_closes_FINAL_ROOT
    K' (le_trans hK hKK')
    (concrete_log_bound_upward_closed K K' hK hKK' hbound)

#print axioms MCore.RH.R0.logMajorant_mono_K
#print axioms MCore.RH.R0.ConcreteLogMajorantCertificate.weakenK
#print axioms MCore.RH.R0.concrete_log_bound_upward_closed
#print axioms MCore.RH.R0.concrete_log_bound_weakenK_closes_FINAL_ROOT

end MCore.RH.R0

```