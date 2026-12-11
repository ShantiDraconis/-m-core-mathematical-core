# Sweep for obligation proofs, 2026-12-11

Question: does any repository of the author already contain a proof that closes an open
obligation (O2–O8), a missing bridge (B2, B5–B8) or a missing linking (L3–L5)?

Answer: one bridge, B2, has an external proof already wired into a branch. No producer O2–O8 is
proved anywhere that was searched. Every declaration that states a Millennium conjecture with no
hypothesis rests on declared axioms, on a vacuous or toy model, or on excluded middle.

## Full history (second pass, same day)

All branches of 77 repositories (40 public, 37 private) were fetched with their full history, and
every Lean file version ever committed was scanned: 17,727 distinct versions, none missing. No declaration that is
clean and states an obligation with no hypothesis exists only in history; every such hit is also
at a branch tip and is discussed below. The obligation-related declarations from clean files are
listed in [Obligations/INDEX.md](Obligations/INDEX.md) (477 entries).

## Joined pass (third pass, same day)

The public repositories and the 14 private ones of the fifth batch (54 in all) were put in one
index, and the routes were joined across repositories. A hypothesis in one repository can be
discharged by a clean statement in another, as long as both use the same definition. The result is
in [Obligations/CHAIN.md](Obligations/CHAIN.md). Joining adds no closure beyond RH (external
proof) and B2 (external FLT proof). Every route for O2, O3 and O4 stops at the producer itself.
Of the analyses not marked as proofs, none completes a missing step.

## Method

- First pass: tips of every branch (`--depth 1`). Second pass: full history (above).
- Every distinct `.lean` file was parsed for `theorem`, `lemma`, `axiom` and `example` whose
  type mentions a target: the producers O2–O8, the bridges B2 and B5–B8, the official statements
  of the seven lines, or common variants (`P ≠ NP`, `MassGap`, `HodgeConjecture`, …).
- Each hit was classified as stated with no hypothesis, conditional, equivalence, negation, or
  axiom. A file was marked dirty if it contains `sorry`, `admit`, `axiom` or `native_decide`.
  Axioms in imported files are not seen by this pass; the hits below were checked by hand.
- A text search cannot certify anything. Only the Lean kernel can, and nothing was compiled.

## Coverage

| Item | Count |
|---|---|
| Repositories searched directly | 91 (40 public, 51 private), all branches, full history |
| Branches | 2,827 |
| Distinct `.lean` files | 12,887 |
| Declarations that mention a target | 2,351 |
| Further repositories seen through snapshots inside `mvei-formal-public` | 46 (snapshot dates vary) |

Not searched yet: 171 of the 222 private repositories. Most of them have names that point to
other subjects (portfolios, events, archives). The workflow `universe-index` in the author's
workspace covers all 263 repositories in one pass.
The 12 private repositories added in the second batch produced no new obligation result: their
unconditional statements rest on `variable` hypotheses or on declared axioms. The 8 of the third
batch (six `hawking-*`, `millennium-mass-gap-I`, `millennium-regularity-I`) contain no Lean file. In the fourth batch (eight Riemann repositories) the only unconditional
statements, `RH_unconditional` and `pipeline_complete`, sit in a file with `sorry`; three of those
repositories contain no Lean file. In the fifth batch (14 repositories) six contain no Lean file;
the statements that look unconditional are a Poincaré classification that assumes a producer
package, and Collatz equivalences in files with `sorry`. None of them concerns O2–O8.
Private repositories are not named here. Sources excluded by the author's decision of November 2026
stay out, and so does any non-mathematical or personal material.

## Results by target

Classes: no hypothesis and clean file; no hypothesis but dirty file; declared `axiom`;
conditional; equivalence; negation.

| Target | Clean | Dirty | Axiom | Conditional | Equivalence | Negation |
|---|---|---|---|---|---|---|
| RH | 31 | 11 | 15 | 413 | 353 | 1 |
| O2 Beal | 2 | 3 | 0 | 211 | 215 | 0 |
| O3 Navier–Stokes | 4 | 9 | 1 | 38 | 14 | 0 |
| O4 P vs NP | 2 | 14 | 10 | 100 | 61 | 14 |
| O5 Hodge | 7 | 1 | 0 | 300 | 4 | 11 |
| O6, O7 BSD | 17 | 1 | 0 | 139 | 32 | 32 |
| O8 Yang–Mills | 30 | 8 | 10 | 225 | 11 | 5 |
| B2 FLT | 1 | 0 | 0 | 7 | 11 | 0 |
| B5 Lefschetz | 5 | 0 | 0 | 11 | 0 | 5 |
| B6 Gross–Zagier–Kolyvagin | 0 | 0 | 0 | 3 | 0 | 0 |
| B7 Osterwalder–Schrader | 2 | 0 | 0 | 0 | 0 | 0 |
| B8 Darmon–Merel | 0 | 0 | 0 | 0 | 4 | 0 |

## The "clean, no hypothesis" hits, checked by hand

- **B2, `ATK.Fermat.fermat : FermatLastTheorem`** (M-Core branch `atk/reducoes-externas-20261015`,
  `atk-fermat/`). It is taken from
  [`anthropics/fermats-last-theorem@6e837e7`](https://github.com/anthropics/fermats-last-theorem), a
  complete Lean proof of FLT (Lean 4.33.1, Mathlib `v4.33.0`, three standard axioms). The external
  repository's README says it builds 60,475 modules. M-Core's `atk-fermat` estimates about 530 CPU
  hours, up to 36 GB in a single module and about 300 GB of disk, so it has not been built here.
  With it, `beal_iff_residual_incondicional` makes Beal equivalent to the residue
  `mdc(x, y, z) ∈ {1, 2}`, narrower than the residue of `ExclusaoResidualDescida` (no factor 3 or
  4). The credit for FLT is the external authors'. Not on M-Core `main`.
- **`NS_final`, `Hodge_final`, `BSD_final`, `YM_final`, `PneqNP_final`, `all_millennium_problems`**
  (M-Core branch `atk/kernel-21-registros`, `kernelaudit/outros/horizon/formal/lean/`). They rest
  on the `Gaps/*.lean` files, which declare 7 to 14 `axiom`s each (for example
  `apriori_critical_bounds`, `tate_conjecture`). Not proofs.
- **Hodge, BSD and Yang–Mills instances** (`hodge_emptyModel`, `hodge_schema_true_instance`,
  `vale_no_vacuo`, `bsd_rank_target_true_instance`, the `*_depende_do_modelo` theorems): true in an
  empty, toy or vacuous model. They show model dependence, not the conjectures.
- **`bsdConjecture_E32`** (M-Core, `ATK/PonteModularCurva32.lean`): the project's L4Base
  statement for the single curve `y² = x³ − x`. It is not O6 (rank at least 2) or O7.
- **Status flags and labels**: `… = false`, `… = true`, `k8_target.gap = .positiveMassGap`. These
  are bookkeeping, not mathematics.
- **`dicotomia : ClayStatementA modeloNS ∨ Explosao`**: a case split, not regularity.
- **Dirty hits** (`p_neq_np : P ≠ NP`, `yang_mills_mass_gap : MassGap > 0`, …): their files use
  `sorry` or declare the conclusion as an `axiom`.

## Consequence for the ledger

- B2 can be closed by an external proof once `atk-fermat` is built on a large machine. That
  narrows Beal's open residue to `mdc(x, y, z) ∈ {1, 2}`.
- O2–O8 remain open. B5–B8 remain unformalized. L3–L5 remain missing.
- Certificate values unchanged: `LINES_GREEN 1/7`, `UNIVERSAL_GREEN false`, `FINAL_ROOT null`.
