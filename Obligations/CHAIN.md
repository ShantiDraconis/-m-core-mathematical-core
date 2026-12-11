# Closure chain, joined across repositories

State on 2026-12-11. Nothing here was compiled. The Lean kernel is the only judge. This file
records which routes exist and where each one stops.

## Method

The author's repositories are treated as one system. One index holds every ref, every version of
every `.lean`, `.md`, `.tex` and `.txt` file in the history, every Lean declaration (binders,
hypotheses, conclusion) and every prose line that states a theorem, a lemma or a proof, or names an
obligation.

On that index a fixpoint is computed:

- A proposition is **closed** when a statement concludes it, the statement's file and the
  account modules it imports have no `sorry`, `admit`, `axiom` or `native_decide`, and every
  hypothesis of the statement is itself closed.
- Equivalences close in both directions. Conjunctions split.
- A statement in one repository can discharge a hypothesis in another.

Two rules keep this from joining things that only look alike:

- **Packages count as hypotheses.** An explicit binder that the conclusion never mentions is a
  hypothesis, for example `(W : CommonPrimeWitnessContract) : BealConjecture`.
- **Names must mean the same thing.** A name with two different definitions in the account
  carries a fingerprint of its definition body, so `Beal.produtor` and `RH.produtor`, or two files
  `Audit8x5.lean` in different repositories, do not join.

The tools are `universe/bin/index.py` and `universe/bin/chain.py` in the author's workspace.
Private sources appear here by path and commit only.

## Coverage of this pass

- 54 repositories in one index: the 40 public ones and 14 private ones.
- 3,032 refs and 36,464 file versions, of which 10,875 are distinct Lean versions.
- 247,896 declarations and 116,993 prose lines.
- The other private repositories were searched one by one in earlier passes ([SWEEP.md](../SWEEP.md))
  and have not yet been joined into the single index.

## Result

| Target | Joined closure | What it rests on |
|---|---|---|
| RH, O1m | closed | the external proof `lsernau/grh-lean@72fead10`, wired into M-Core `ATK.Terminal.RH` |
| B2 (FLT) | closed | the external proof `anthropics/fermats-last-theorem@6e837e7`, M-Core `atk-fermat`, not built |
| Beal, O2 | open | every route ends at `ExclusaoResidualDescida` or at an equivalent residue |
| Navier–Stokes, O3 | open | every route ends at `EnstrophyAPrioriBound modeloNS` (`PonteNS.EnstrofiaGlobal`) |
| P vs NP, O4 | open | every route ends at `SATNotInP modeloPNP SAT` or at a package that contains it |
| Hodge, O5 | open | producer packages over a model, plus the missing L3 |
| BSD, O6, O7 | open | rank and leading-term bridges, plus the partial L4 |
| Yang–Mills, O8 | open | physical inputs stated as hypotheses, plus the missing L5 |

Joining the repositories adds no closure beyond the two external proofs. Before the two rules
above were in place, the graph showed apparent closures of Beal, O2, P vs NP and O4. Five were read
by hand, and each one fails:

- `witness_contract_closes_beal` assumes the package `CommonPrimeWitnessContract`.
- `pneNP_iff_fc` assumes the package `Transcodificadores`.
- `pnp_final_pair_closes` assumes the package `PNPFinalPair`.
- In `Termos.Beal.fecha`, the hypothesis `produtor` is O2, not the `produtor` of RH.
- `beal_iff_deltaStar` defines `QuantifierMatch` as Beal itself. The joined chain took a
  different `QuantifierMatch` from another repository.

The rest, the `Endpoint` and `Gap` chains for P vs NP, passed through names with several
definitions, and the fingerprint rule excludes them.

## Frontier: the leaves where every route stops

Each target has the leaves below: hypotheses that no clean statement anywhere in the index
concludes. Full data is in [chain/frontier.json](chain/frontier.json), with the routes in
[chain/closure.json](chain/closure.json).

- **O2 (Beal):** `ExclusaoResidualDescida` itself. The other leaves are equivalent forms or
  packages that contain it: `ExclusaoResidualFinal`, the four `ATK_Q*` residual cases,
  `ArithmeticResidue`, `∀ d : BealData, gcd3 d ≠ 1`, and the exclusion or producer
  certificates. On the bridged route the leaf is `DarmonMerel` (B8).
- **O3 (Navier–Stokes):** `EnstrophyAPrioriBound modeloNS`, which is `PonteNS.EnstrofiaGlobal`
  through `produtorO3_iff`.
- **O4 (P vs NP):** `SAT ∉ P` in the faithful model. The other leaves restate it as circuit lower
  bounds (`∀ k, ∃ n₀, ∀ n ≥ n₀, CircuitSize SAT n > n ^ k`, `¬ NP ⊆ Ppoly`), as diagonal or
  self-reference principles, or as certificate packages.
- **O5–O8:** producer packages parametrized by a model (`HodgeTerminalProducer M`,
  `B.RankBridge`, `GlobalHamiltonian H`, …). Some Yang–Mills routes assume physical inputs, such
  as `Λ_QCD = 1.0`, linear confinement, `Supersymmetry4D` and `Compactification`, which are not
  mathematical theorems.

## Analyses not marked as proofs

For every leaf, the prose of every version (Markdown, TeX, text and Lean comments) was searched
for statements, proofs or obligation tags that mention it. That gives 798 prose lines. The ones
that mention O2, O4 and B8 were read by hand. All of them are one of these:

- an equivalence already in Lean (`beal_incondicional`, `descida_iff_seis`,
  `residual442_iff_descida`);
- a reduction conditional on `DarmonMerel` or `FermatLastTheorem`;
- an audit or status note.

None of them is an argument for a leaf that is complete but not marked as a proof. Two
unconditional partial results bear on B8's square case `xⁿ + yⁿ = z²`:

- `A⁶ + B⁶ ≠ C²`, already in the project (`dmSq_seis`, through Euler and FLT(3)).
- `x⁴ + y⁴ ≠ z²`, in Mathlib (`not_fermat_42`). It gives every exponent that is a multiple of 4.

The general case of B8 needs Darmon–Merel, which uses modularity and is not formalized.

## Next step

The workflow `universe-index` in the author's workspace builds the same index and graph over every
repository of the account (263) and keeps the database as a release asset. This file is updated
from its public output.
