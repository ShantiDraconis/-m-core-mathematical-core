# SU204 — Quantitative gain and constructive total nonnegativity
Preserve historical counterexamples ganho_estrito_nao_basta and psd_nao_tn; they are valid, not defective proofs.
## Gain upgrade
If D_n>=0 and D_(n+1)<=(1-alpha_n)D_n with 0<=alpha_n<=1, induction gives D_N<=D_0 product_(n<N)(1-alpha_n)<=D_0 exp(-sum_(n<N)alpha_n), using 1-x<=exp(-x). Divergence of the gain sum implies D_N->0. For alpha_n=1/(n+2), telescoping gives D_N<=D_0/(N+1). Application to actual Baez-Duarte residual requires independent proof of the gain bound; no such proof here.
## TN upgrade
Square upper or lower bidiagonal matrices with nonnegative entries are totally nonnegative: every nonzero minor term has order-preserving matching, so its determinant is nonnegative. Cauchy-Binet preserves TN under finite products. Entrywise convergence preserves every fixed finite minor by polynomial continuity. In growing dimensions require each fixed minor eventually defined. Thus products of nonnegative bidiagonal factors converging entrywise to Toeplitz(aXi) imply RH by historical ATK.ProdTN.rh_de_aproximacoes_tn. In particular finite lower Toeplitz factors I+c S, c>=0, with S the lower shift, encode positive linear factors. The independent coefficient approximation remains open; historical rh_iff_fatores_positivos identifies its equivalence to RH.
## Status
Generic strengthened lemmas proved in text. Historical source unchanged to preserve valid counterexamples. Neither arithmetic gain nor TN producer established. No Lean compilation. FINAL_ROOT 0/1.
