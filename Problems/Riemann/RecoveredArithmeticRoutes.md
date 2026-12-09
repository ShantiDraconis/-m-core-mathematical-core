# Recovered arithmetic routes — MC-RH-020/021

## Provenance
Historical sources from mvei-formal-public@4776e29fe3db431657195f2d376145e1b23859ca, branch snapshot attack_rh-g6g8-kfar-interface-20260926. Archived verbatim under ../../Formalization/Riemann/Recovered/Archive/.

- Claim5_BalancedMobiusEstermannHabitant.lean.txt
- Claim5_ConcreteMobiusVasyuninData.lean.txt
- Claim5_CorrelatedBalancedDecay.lean.txt
- Claim5_MobiusTaperAsymptotics.lean.txt

## Mathematical interfaces
For finite blocks B, C_B = Σ_i a_i b_i, E_a=Σ_i a_i², E_b=Σ_i b_i². Cauchy–Schwarz gives |C_B|²≤E_a E_b. Triangle inequality gives |Σ_B C_B|≤Σ_B |C_B|≤Σ_B sqrt(E_a E_b). These elementary inequalities are unconditional; decay of either majorant is not established. Historical hdecay is an input, not a producer.

The historical taper w_N(n)=1−log(n)/log(N) for 1≤n≤N, N>1, tends to 1 for each fixed n. Pointwise convergence does not imply convergence of the Gram energy.

## MC-RH-021 — first arithmetic block
For the prefix interpolant of MC-RH-019, R_N(m)=M(m)−M(N)+(N+1)A_N for N<m≤2N+1. Let L=N+1, X_m=M(m)−M(N), C=(N+1)A_N, Xbar=Σ X_m/L. Then Σ (X_m+C)²=Σ(X_m−Xbar)²+L(Xbar+C)² and Σ(X_m−Xbar)²=(1/(2L))Σ_{m,l}(M(m)−M(l))². Both follow by expanding squares and Σ(X_m−Xbar)=0. Since weights are comparable to N^−2, first-block energy tends to zero iff the variance is o(N²) and Xbar+C=o(sqrt N). Neither asymptotic estimate is established.

## Dependency boundary
Recovered/CoefficientPythagoras.lean, CoefficientGramEnergy.lean and ExplicitCoefficientProducer.lean supply historical interfaces; their imports must be resolved and recompiled. The Vasyunin blocks are coefficient-index blocks, not Mertens intervals. No equivalence between their decay targets is asserted.

Open: CONCRETE_BALANCED_MOBIUS_ESTERMANN_DECAY; CONCRETE_CORRELATED_BALANCED_DECAY; MC-RH-020 intermediate energy; MC-RH-021 variance and mean. Independent RH terminal remains open. No external RH proof imported here. Status: elementary identities proved in text; archival Lean sources not newly certified.
