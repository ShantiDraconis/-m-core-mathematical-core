# MC-RH-030 — Diagonal constrained producer
Text proof, not kernel-certified.
Let H_w be weighted sequence space, w_m=1/(m(m+1)), and V_K=span(phi_2,...,phi_K). For each fixed n the prefix evaluation P_n:H_w→R^n is bounded, with Euclidean operator norm at most sqrt(n(n+1)). The prefix spanning argument in MC-RH-029 supplies a linear right inverse T_n:R^n→V_{n+1}. Put C_n=||T_n|| ||P_n||.
For K>=n+1 and optimal residual r_K=1-f_K, define corrected approximant g_{n,K}=f_K+T_n P_n r_K. Its first n residual coordinates vanish and ||1-g_{n,K}||≤(1+C_n)||r_K||. Hence constrained squared error E_{n,K}≤(1+C_n)^2 D_K.
If inf_K D_K=0, choose the least K>=n+1 with D_K<1/[n²(1+C_n)^2]. Then E_{n,K}<1/n², and the adaptive tail bound of MC-RH-029 applies. Conversely existence of any such vanishing constrained family implies inf_K D_K=0.
This proves equivalence of the diagonal constrained producer and zero distance, not existence of the least K unconditionally. The search terminates iff the needed thresholds are attained; universal termination is the missing analytic obligation. No RH proof or independent terminal certificate.
