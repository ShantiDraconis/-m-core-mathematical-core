# MC-RH-028 — Reconstructed producer chain
Status: exact interfaces recovered; analytic inhabitant not established.
Sources (immutable):
- https://github.com/ShantiDraconis/atk-riemann-public/blob/fe83a2cc3b1106a0f0851c8844ef2e0bf25e29db/branches/m-core-riemann/attack_kfar-weighted-bilinear-decay-20260926/lean/MCore/RH/NB/WeightedModularMultiStateGap.lean
- https://github.com/ShantiDraconis/atk-riemann-public/blob/fe83a2cc3b1106a0f0851c8844ef2e0bf25e29db/branches/m-core-riemann/attack_kfar-weighted-bilinear-decay-20260926/lean/MCore/RH/NB/WeightedModularBilinearDecay.lean
- https://github.com/ShantiDraconis/M-Core/blob/3bad225735a96d528dc13afe47202e19ee4bd84b/atk-kernel/ATK/LeisDeGanho.lean

Arithmetic chain: concrete coefficients and Vasyunin kernel -> exact_S (must be instantiated) -> contract_eq_S -> WeightedModularMultiStateGap -> KFarVanishes -> ArithmeticTransformData. The last three are equivalent certificates, not independent sources of decay. The first analytic input is a vanishing envelope of the signed global sum. A further bound for the full residual, including non-FAR terms, is required before invoking QuantitativeUpperBound.
Variational chain: restricted Gram -> Schur gain -> normalized correlations -> divergent relative gains -> zero distance -> classical BD criterion.
Do not identify the signed FAR scalar with the nonnegative squared correlations of the optimal residual: the coefficients, normalization and domains differ. A transport inequality must be proved or each route kept separate.
New abstract composition below: a block energy inequality with a nonnegative majorant, and a vanishing majorant, yields the terminal via squeeze. No claim that the concrete majorant exists.