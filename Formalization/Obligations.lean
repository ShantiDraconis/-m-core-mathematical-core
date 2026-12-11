import ATK.Terminal.RH
import ATK.ObligationsClosed
import ATK.ProducerPropagation
import ATK.BealCompleto

/-!
# Obligations of the seven lines: statements and what the kernel has

NOT COMPILED. Names and types are copied from M-Core `main` (`52eb8aa`), whose port to
Lean 4.35.0 compiled 503/503 modules. Build against it before citing anything here as certified.

Only obligations are recorded: producers O1m–O8, bridges B1–B10, linkings L1–L5 and the official
statements. Status and sources: `OBLIGATIONS.md` and `SWEEP.md`.

Kernel status on M-Core `main`:
- proved: B1, B3, B4, B9; linkings L1, L2; O1m and RH through the external proof
  `lsernau/grh-lean@72fead10`;
- external proof, not built here: B2 (`anthropics/fermats-last-theorem@6e837e7`, M-Core branch
  `atk/reducoes-externas-20261015`);
- published, not formalized: B5, B6, B7, B8, B10;
- missing: L3, L5; partial: L4;
- open: O2, O3, O4, O5, O6, O7, O8.
-/

set_option autoImplicit false

namespace MCore.Obligations

/-! ## Producers with a faithful statement -/

/-- O1m: the Nyman–Beurling–Báez-Duarte distance tends to 0. Equivalent to RH. -/
abbrev O1m : Prop := Filter.Tendsto ATK.Conditional.Riemann.DN Filter.atTop (nhds 0)

/-- O2: residual exclusion for Beal. Equivalent to Beal (`beal_iff_O2`). -/
abbrev O2 : Prop := ATK.BealFermatDescent.ExclusaoResidualDescida

/-- O3: a priori enstrophy bound in the faithful Navier–Stokes model (L1). -/
abbrev O3 : Prop := ATK.Conditional.NavierStokes.EnstrophyAPrioriBound ATK.LigacaoNS.modeloNS

/-- O4: SAT is not in P, in the faithful Turing-machine model (L2). -/
abbrev O4 : Prop := ATK.Conditional.PvsNP.SATNotInP ATK.ModeloPNP.modeloPNP ATK.ModeloPNP.SAT

/-! O5–O8 are stated over the models `HodgeModel`, `BSDModel` and `YMModel`, whose linkings L3–L5
are not faithful yet; in those models the statement is true in one model and false in another. -/

/-! ## Proved bridges (kernel, M-Core `main`) -/

theorem B1 : ATK.Conditional.Riemann.BaezDuarteCriterion := ATK.ObligationsClosed.B1

theorem B3 : ATK.Conditional.NavierStokes.EnstrophyBlowupCriterion ATK.LigacaoNS.modeloNS :=
  ATK.ObligationsClosed.B3

theorem B4 : ATK.Conditional.PvsNP.CookLevin ATK.ModeloPNP.modeloPNP ATK.ModeloPNP.SAT :=
  ATK.ObligationsClosed.B4

theorem B9 : ATK.BohrLandau.TeoremaBohrLandau := ATK.ObligationsClosed.B9

/-! ## What each producer gives -/

/-- O1m holds, from the external proof of RH. -/
theorem o1m : O1m := ATK.Terminal.RH.produtor

/-- RH, from the external proof, through the gate. -/
theorem rh : RiemannHypothesis := ATK.Terminal.RH.terminal

/-- Beal is equivalent to O2, with no bridge. -/
theorem beal_iff_O2 : ATK.Conditional.Beal.BealConjecture ↔ O2 :=
  ATK.BealCompleto.beal_incondicional

/-- O3 gives the Clay statement (A) in the faithful model, through B3. -/
theorem ns_of_O3 : O3 → ATK.Conditional.NavierStokes.ClayStatementA ATK.LigacaoNS.modeloNS :=
  ATK.ProducerPropagation.ns_concrete

/-- O4 gives P ≠ NP in the faithful model, through B4. -/
theorem pnp_of_O4 : O4 → ATK.Conditional.PvsNP.PneNP ATK.ModeloPNP.modeloPNP :=
  ATK.ProducerPropagation.pnp_concrete

end MCore.Obligations

#print axioms MCore.Obligations.o1m
#print axioms MCore.Obligations.beal_iff_O2
#print axioms MCore.Obligations.ns_of_O3
#print axioms MCore.Obligations.pnp_of_O4
