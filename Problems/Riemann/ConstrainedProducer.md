# MC-RH-029 — Constrained producer
Text proof; not kernel-certified.
Let phi_k(m)=(m mod k)/k, w_m=1/[m(m+1)], and H the positive definite restricted Gram matrix for k=2,...,K. Let b_k=<1,phi_k>. For a feasible prefix constraint A c=1 (rows m=1,...,N), minimize E(c)=1-2 b^T c+c^T H c. Write c0=H^{-1}b. Completing the square gives E(c)=D_K+(c-c0)^T H(c-c0).
With B=A H^{-1} A^T and r=1-A c0, feasibility implies r in range B. The unique minimizer is c*=c0+H^{-1}A^T B^+ r. Indeed A c*=1, and the correction is H-orthogonal to ker A. The exact minimum is D_K+r^T B^+ r.
For fixed N and K>=N+1 the constraints are feasible: phi_k(m)=m/k-floor(m/k), and the differences phi_k-(N+1)/k phi_{N+1}=-floor(m/k) on m<=N for k<=N. Together with phi_{N+1}(m)=m/(N+1), these span all prefix vectors by triangular elimination on m=1,...,N.
For any coefficient vector the distant tail after M is bounded by (1+||c||_1)^2/(M+1). Choose M>=N^2(1+||c*||_1)^2, making this <=1/N^2 without assuming coefficient growth.
Thus the exact remaining intermediate energy differs from D_K+r^T B^+r by at most 1/N^2. This is a constructive finite optimizer, not an unconditional convergence proof. In particular proving its intermediate energy tends to zero would imply D_K tends to zero and RH. No such estimate established here.
