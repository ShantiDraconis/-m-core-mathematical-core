# Periodic residual capture (MC-RH-031)
For the restricted arithmetic model let w_m=1/[m(m+1)], phi_k(m)=(m mod k)/k, r_N=1-P_N 1, D_N=||r_N||². Fix N≥2. The residual is periodic with period L=lcm(2,...,N). Write B=||r_N||∞ and a=L⁻¹ sum_{m=1}^L r_N(m).
For k≥2 define z_k=<r_N,phi_k>. Splitting at k gives exactly
k z_k = sum_{m=1}^{k-1} r_N(m)/(m+1) + k sum_{m≥k} r_N(m) phi_k(m) w_m.
The second term has absolute value ≤B by telescoping weights.
Put u_m=r_N(m)-a and U_t=sum_{m≤t}u_m. Periodicity gives |U_t|≤2BL, and also |U_t|≤2Bt. Abel summation yields
sum_{m=1}^{k-1} u_m/(m+1) = U_{k-1}/k + sum_{m=1}^{k-2} U_m/[(m+1)(m+2)].
Splitting at L and using the two bounds gives absolute value ≤ 2B(2+log L) (a conservative bound). Since sum_{m=1}^{k-1}1/(m+1)=H_k-1 and |H_k-1-log k|≤1,
|k z_k-a log k|≤2B(3+log L).
Thus for fixed N, k z_k/log k→a unconditionally. If a≠0 and log k≥4B(3+log L)/|a| then |z_k|≥|a| log k/(2k).
For K beyond this threshold, sum_{k=K+1}^{2K}|z_k|²≥a² log² K/(16K). Projection of the residual onto the enlarged span gives a corresponding positive finite gain by the Gram trace bound ≤2 log 2 for the restricted generators in this block.
This does not prove RH: a may vanish, B and L depend on N, and the threshold need not be comparable to N. Even a nonzero fixed-N mean and a positive finite gain do not imply divergent relative gains. No uniform lower bound a²/D_N or control of the growing threshold has been established. The result is a fixed-residual asymptotic, not a uniform producer. Independent FINAL_ROOT remains 0/1. No Lean compilation performed.
