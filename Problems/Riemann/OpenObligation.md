# Open mathematical obligation
Prove D_N→0 without assuming RH. Sufficient targets: divergent sum of relative dyadic gains, or a Dirichlet polynomial family with weighted Mellin error tending to zero. Neither is established. Numerical trends do not certify infinite limits.

## Status on 2026-12-11

- External closure: M-Core `main` (`52eb8aa`) proves `Tendsto DN atTop (nhds 0)` as `ATK.Terminal.RH.produtor`, from `riemannHypothesis` in `lsernau/grh-lean@72fead10`. It does not assume RH; it uses an external proof of RH. The build was local only. See [OBLIGATIONS.md](../../OBLIGATIONS.md).
- Independent route: still open. SU220 reduces it to Σ g_j = ∞, where g_j = 1 − D_{N_{j+1}}/D_{N_j} and N_j = 2^(2^j). The missing estimate is an unconditional bound on the signed cumulative deficits of the concrete Báez-Duarte generators.
- Scale: sup_j L_j D_{N_j} < ∞ gives D_N = O(1/log N). That is stronger than D_N → 0, is not known to follow from RH, and is not given by the external proof.
