# MC-RH-026 — Optimal block energy
Proof in text, not kernel-certified. Restricted weighted space with w_m=1/(m(m+1)), phi_k=(m mod k)/k. Let r_N be the optimal projection residual and D_N its squared norm. Then 0≤D_N≤1 and r_N is orthogonal to old generators.

For a complete block (T,2T], T=2^j N, W=T/((T+1)(2T+1)). Its weighted mean square A satisfies A≤D_N/W≤6T D_N for T≥1. Hence A/N≤6·2^j D_N≤6·2^j. This proves O_j(N), not uniform O(N) over j, nor o(N). For a truncated last block use its actual mass, not the complete-block lower bound. Optimal residuals need not vanish on the initial cells; no inherited prefix or far-tail claim.

For N=2^j, let z be correlations of r_N with the next block and S the Gram matrix of new generators projected off the old span. Exact gain Δ_j=z^T S^{-1}z=D_N−D_{2N}. Since S positive definite, Δ_j≥||z||²/tr(S). With K=log(2π)−γ, ||phi_k||²≤K/k follows by subtracting the tail of rho_k and using the restricted norm formula ||phi_k||²=(K/k)−2<rho_k,rho_1>/k+K/k²; alternatively use the safe triangle bound ||phi_k||²≤K(1+1/sqrt(k))²/k. Thus tr(S)≤4K log 2. A sufficient new analytic estimate is Σ_{N<k≤2N}|<r_N,phi_k>|²≥4K log(2) c D_N/j eventually for c>0. Then Δ_j/D_N≥c/j, and the product bound gives D_N→0. This estimate remains OPEN; it is not implied by orthogonality or finite numerical experiments. No RH assumption used for finite identities.

Independent certification requires actual analytic producer, concrete BD bridge, kernel build and transitive dependency audit excluding imported RH proof. No certification claimed.
