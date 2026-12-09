# MC-RH-027 — Restricted capture correction
Proof in text; not kernel-certified.
For k≥2, phi_k(m)=(m mod k)/k. Its squared weighted norm is bounded by
Σ_{m<k} m/[k²(m+1)] + Σ_{m≥k} 1/[m(m+1)] < 2/k.
Indeed the first sum is <1/k and the second telescopes to 1/k. This replaces the unjustified sharper K/k claim in MC-RH-026; its safe triangle bound remains valid.
For N≥2 the projected new block Gram matrix S has trace ≤2 Σ_{k=N+1}^{2N}1/k≤2 log 2. Consequently D_N−D_{2N}≥||z_N||²/(2 log 2), with z_N the new correlations of the optimal restricted residual. A sufficient open estimate is ||z_{2^j}||²≥2 log(2) c D_{2^j}/j eventually.
More generally Σ_j ||z_{2^j}||²/D_{2^j}=∞ suffices, without a pointwise rate. This is not known to follow from the finite identities. Exact relative Schur gains have divergent sum iff D_N→0: for 0≤η<1, η≤−log(1−η), and when Ση is finite, eventually η≤1/2 so −log(1−η)≤2η.
Historical ATK.LeisDeGanho uses consecutive indices and the unrestricted DN; do not identify its η with the restricted dyadic η. The convergence criteria agree via tail correction, not termwise equality.
Historical ContracaoDN and LeisDeGanho rule out overly strong contraction under the published logarithmic floor. Finite numerical samples do not decide convergence.
OPEN: prove divergent normalized correlation sum or another unconditional producer. No FINAL_ROOT certificate.
