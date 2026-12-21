# Obligation ledger

State on 2026-12-11. Nothing here was compiled in this round. Nothing here proves any of the
open problems.

Sources:
- this repository, `main` at `29592c3`;
- [M-Core](https://github.com/ShantiDraconis/M-Core) `main` at `52eb8aa`: `atk-kernel/scripts/terminal_gates.json`,
  `atk-kernel/scripts/obligations.json`, `atk-kernel/audits/rh_portao_certificado.json`.

## Green criterion

A line is green when a theorem with no hypotheses, whose type is the official statement, is
accepted by the Lean kernel using only `propext`, `Classical.choice` and `Quot.sound`, with no
`sorry`. A parametric line also needs its linking (L1–L5) closed. The judge is
`atk-kernel/scripts/universal_green.py` in M-Core.

## Vector state

[veritas/ESTADO.md](veritas/ESTADO.md) gives each obligation and each line as a vector (pro, contra) in percent, reported as true / false / coexistent / nothing, computed by `veritas/veritas_estado.py` from M-Core `obligations.json` and `terminal_gates.json`. It measures certification, not likelihood, and it does not change the green criterion above. The logic is in [Formalization/Foundations/Veritas.lean](Formalization/Foundations/Veritas.lean) (Lean core, not compiled in this round).

## Summary

| Line | Linking | Bridges | Producer | Gate |
|---|---|---|---|---|
| RH | not required | B1 in kernel | O1m from an external proof | PROVED, local build only |
| Beal | not required | none (direct route); B2 external proof, not built; B8 (bridged route) | O2 | OPEN |
| Navier–Stokes | L1 in kernel | B3 in kernel | O3 | OPEN |
| P vs NP | L2 in kernel | B4 in kernel | O4 | OPEN |
| Hodge | L3 missing | B5 published, not formalized | O5 | OPEN |
| BSD | L4 partial | B6 published, not formalized | O6, O7 | OPEN |
| Yang–Mills | L5 missing | B7 published, not formalized | O8 | OPEN |

Certificate values that can be issued today: `LINES_GREEN 1/7`, `UNIVERSAL_GREEN false`,
`FINAL_ROOT null`. The RH line still needs a reproducible build (CI or an independent machine).

## Lines

### RH

- Statement: Mathlib `RiemannHypothesis`.
- B1 (Nyman, Beurling, Báez-Duarte): `ATK.ObligationsClosed.B1`, in kernel. Equivalence
  `ATK.NecessidadeRH.rh_iff_DN : RiemannHypothesis ↔ Tendsto DN atTop (nhds 0)`, in kernel.
- O1m, `Tendsto ATK.Conditional.Riemann.DN atTop (nhds 0)`:
  `ATK.Terminal.RH.produtor := rh_iff_DN.mp riemannHypothesis`, where `riemannHypothesis` comes
  from [`lsernau/grh-lean@72fead10`](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207),
  module `Main`. Terminal: `ATK.Terminal.RH.terminal : RiemannHypothesis`.
- Build record (`rh_portao_certificado.json`): Lean 4.35.0, Mathlib `56a00585`, 9898 jobs,
  0 errors; `produtor` and `terminal` use only the three allowed axioms. Built locally on
  2 CPUs; not reproduced in CI.
- Credit: the mathematics is that of the external proof. Its README says it is based on Levent
  Alpöge's proof, with Claude, that it has passed machine checks only, and that no mathematician
  has read it through. License Apache 2.0, Anthropic PBC.
- Registry gap: M-Core `obligations.json` still declares O1m `OPEN_MATH`.
- Independent route (SU186–SU220): open. See [OpenObligation.md](Problems/Riemann/OpenObligation.md).

### Beal

- Statement: `ATK.Conditional.Beal.BealConjecture`.
- Direct route: O2, `ATK.BealFermatDescent.ExclusaoResidualDescida`, equivalent to Beal by
  `ATK.BealCompleto.beal_incondicional`. Open.
- Bridged route: B2 `FermatLastTheorem`, B8 Darmon–Merel (not formalized), plus the residual
  exclusion `ExclusaoResidualFinal`. Open.
- B2 has a complete external Lean proof,
  [`anthropics/fermats-last-theorem@6e837e7`](https://github.com/anthropics/fermats-last-theorem).
  M-Core wires it in on branch `atk/reducoes-externas-20261015` (`atk-fermat/`):
  `ATK.Fermat.fermat : FermatLastTheorem`. With it, `beal_iff_residual_incondicional` makes Beal
  equivalent to `ResidualMdcAteDois`, the cases with `mdc(x, y, z) ≤ 2`. Not built (about
  530 CPU hours), not on M-Core `main`. Credit for FLT is the external authors'. See
  [SWEEP.md](SWEEP.md).

### Navier–Stokes

- Statement in the model: `ClayStatementA modeloGenuino`.
- L1 `ATK.LigacaoNS.clayA_iff` and B3 `ATK.ObligationsClosed.B3`: in kernel.
- O3, `EnstrophyAPrioriBound` for every smooth admissible datum: open.
- Known obstructions: the route `S ≤ θνz + C·y²` is refuted in the project, and
  `y' = −a·y + b·y³` blows up when `b·y₀² > a`, so that inequality alone does not suffice.

### P vs NP

- Statement in the model: `PneNP modeloGenuino`.
- L2 `ATK.ModeloPNP.fielL2` and B4 (Cook–Levin on the genuine model) `ATK.ObligationsClosed.B4`:
  in kernel.
- O4, `SAT ∉ P`: open.

### Hodge

- L3: missing. Mathlib has no rational cohomology with Hodge decomposition for smooth projective
  complex varieties. Partial base: `ATK/L3Base.lean`.
- B5, Lefschetz (1,1): published, not formalized.
- O5, Hodge classes algebraic for `2 ≤ p ≤ dim X − 2`: open.

### BSD

- L4: partial (rank part over `WeierstrassCurve.LSeries`, `ATK/LigacaoBSD.lean`).
- B6, Gross–Zagier and Kolyvagin (with Breuil–Conrad–Diamond–Taylor): published, not
  formalized. It covers analytic rank at most 1.
- O6, analytic rank at least 2: open. O7, finiteness of Ш and the leading-term formula: open.

### Yang–Mills

- L5: missing (Osterwalder–Schrader or Wightman axioms, Hamiltonian spectrum). Partial base:
  `ATK/L5Base.lean`.
- B7, Osterwalder–Schrader reconstruction: published, not formalized; M-Core proves it only for a
  lattice toy model.
- O8, a 4D construction for every compact simple group with OS axioms and clustering `m > 0`:
  open.

## What the proved line carries forward

A proof of `RiemannHypothesis` turns every M-Core theorem of the form `RiemannHypothesis → P` or
`RiemannHypothesis ↔ P` into `P` with no hypothesis. Logic carries nothing further: no theorem in
M-Core has RH as a hypothesis for Navier–Stokes, P vs NP, Hodge, BSD or Yang–Mills, so those lines
gain nothing.

- Already discharged in M-Core: `ATK.HerancaRH` (19 corollaries, 98 equivalences). It is not
  imported by `ATK.lean`; build it with `lake build ATK.HerancaRH`.
- Second batch, here: [RHInheritance.lean](Formalization/Riemann/RHInheritance.lean), not
  compiled. It covers Lindelöf; von Koch with `log²` for ψ, θ and π; Littlewood's oscillation of
  `ψ(x) − x` and `π(x) − Li(x)`, with infinitely many sign changes; primes in
  `(x, x + C√x log³x]`; `Σ μ(n) n^{−s} → 1/ζ(s)` for `Re s > 1/2`; the Turán inequalities for Ξ;
  and the Nyman–Beurling residual below every `ε`.
- Beal: `ClosedMathFaithful` is `RH ∧ BealConjecture`. With RH proved, it is equivalent to O2
  alone (`verdeFiel_iff_O2`). The faithful closure now depends only on
  `ExclusaoResidualDescida`.
- Still open after RH: the R01 rate `D_N ≤ K / log(N + 2)`, which is stronger than RH.

## Model dependence

For Navier–Stokes and P vs NP (`ATK.FinalRoot`), and for Hodge, BSD and Yang–Mills
(`research/obrigacoes-parametros/DependenciaModelo.lean` on the M-Core branch
`publico/obrigacoes-parametros-20261208`, not compiled), the parametric statement is true in one
model and false in another. A parametric gate certifies nothing without a faithful linking.

## Auditor caveat

In M-Core `check_axioms.py`, an obligation of kind `LIGAÇÃO` becomes `CLOSED` through a human
review entry (`revisao_humana`), not through a theorem. L1 and L2 have fidelity theorems
(`clayA_iff`, `fielL2`). L3–L5 would not need one, so a trivial `modeloGenuino` could light
Hodge, BSD or Yang–Mills. Proposed fix, not yet applied: require a kernel fidelity theorem before
any linking is `CLOSED`.

## Search coverage

- This repository: one branch, `main`; 27 `.lean` files with no `sorry`, `admit` or `axiom`.
  There is no Lake project here; the files import `ATK.*` from M-Core and have not been compiled.
- Sweep of 2026-12-08 over the author's repositories (46 repositories, 2,807 branches,
  24,431 Lean file versions, text search): no proof of O2–O8. The newer Beal and P ≠ NP
  candidates used `sorry` or `axiom`. A statement rewritten under another name could escape a
  text search.
- Sweep of 2026-12-11 ([SWEEP.md](SWEEP.md)): 49 repositories searched directly, plus snapshots
  of 46 more; 2,827 branch tips; 12,887 distinct Lean files. No proof of O2–O8. The only new
  closure is B2 through the external FLT proof. The "final theorem" files for Navier–Stokes,
  Hodge, BSD, Yang–Mills and P vs NP rest on declared axioms.

## What would close each open line

- Beal: a proof of O2, or B2 and B8 plus the residual exclusion.
- Navier–Stokes, P vs NP: proofs of O3 and O4. These are the problems themselves.
- Hodge, BSD, Yang–Mills: a faithful linking (L3, L4, L5), the bridge, and the producer.
