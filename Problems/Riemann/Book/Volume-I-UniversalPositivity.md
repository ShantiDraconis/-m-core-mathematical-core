# Unconditional Universal Positivity
Tiago Fagliari — Shanti Draconis

Research edition; open obligations are not certified.

---
## Papers/01-IntervalMoments.md
# Interval Certification of Riemann Xi Moments and Finite Hankel Margins

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

Define M_n=integral_0^infty t^(2n) Phi(t) dt with Phi(t)=sum_{k>=1} pi k²(2 pi k² exp(4t)-3) exp(5t-pi k² exp(4t)). Each summand is positive. Historical jensen.py and grupo3.py provide finite numerical experiments, not interval certificates.

For t>=0, the kth summand is bounded above by 2 pi² k^4 exp(9t-pi k² exp(4t)). For k>K, k²>=k and exp(4t)>=1, so on [0,T] the omitted integral is at most 2 pi² exp(9T) T^(2n+1)/(2n+1) sum_{k>K} k^4 exp(-pi k). The geometric-polynomial series is explicitly summable. For t>=T, exp(4t)>=exp(4T)(1+4(t-T)); hence the kth term is bounded by 2 pi² k^4 exp(9T-pi k² exp(4T)) exp(-(4pi k² exp(4T)-9)(t-T)). Integrate the polynomial (T+u)^(2n) against this exponential by the binomial theorem. These bounds yield a rigorous quadrature protocol using interval rectangles on the compact region. If L_n<=M_n<=U_n and 7 U_0 U_2<15 L_1², SU165 gives D2>0. No actual interval execution is claimed here.

Reference: Csordas and Varga, Constructive Approximation 4 (1988), 175–198, doi:10.1007/BF02075457. Historical sources: XiMomentos.lean, Numerics/Historical/jensen.py, SU161–SU165. Status: analytic error bounds derived; numerical certificate pending.

## SU166 executed interval experiment
Using mpmath.iv at 35 decimal digits, 65536 interval rectangles on [0,2], k=1..4, with positive omitted tails: M0 in [0.06211199,0.06216821], M1 in [0.00071731,0.00071843], M2 in [0.0000231255,0.0000231690], M3 in [0.00000116923,0.00000117177]. Direct interval evaluation with unrounded endpoints gives 15+R(3S-10) in [0.12792449814259,0.31296511359793], hence positive. For omitted k>=5 use k²>=5k and ratio <=(6/5)^4 exp(-5pi). For t>=2 split exp(-pi k² exp(8)) into two halves, bound one by exp(-pi exp(8)/2), the other by 2^(-k), sum k^4/2^k=150, and use decay rate >=1. Integrate polynomial (2+u)^(2n) exp(-u) exactly. Finite numerical interval result, not Lean checked; independent reproduction recommended. The simpler SU165 threshold is not needed. Universal Hankel positivity remains open.

---
## Papers/02-LogarithmicHankel.md
# Logarithmic Hankel Positivity and the Riemann Hypothesis

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

Let F(w)=xi(1/2+sqrt(w)) and define m_n by F'/F=sum_{n>=0}(-1)^n m_n w^n near zero. Under RH the genus-zero product gives m_n=sum_j h_j/r_j^(n+1), with distinct r_j>0 and multiplicities h_j. Thus m_n are moments of the finite positive measure sum_j (h_j/r_j) delta_(1/r_j). Infinite support makes both Hankel quadratic forms strictly positive for every nonzero polynomial.

Conversely if both Hankel families are positive semidefinite, the Stieltjes moment theorem supplies a positive measure on [0,infty). Analyticity near zero bounds m_n by C A^n, forcing support in [0,A] (any positive mass beyond A contradicts the bound). Its transform integral (1+wx)^(-1) dmu(x) agrees locally with F'/F and extends analytically off the negative real axis. By meromorphic uniqueness F'/F has no poles there, so F has no zeros there. Hence RH. This is an equivalence, not unconditional positivity. Original integral Hankel positivity is distinct; SU153 gives m=(1,1,2,5,51/4) with adjacent 2x2 determinants positive but 3x3 determinant -1/4. Historical SU145, SU155. Status: mathematical criterion; universal premise open.

---
## Recovered/SU141-SU145-moment-transfer-audit.md
# SU141–SU145: exact moment-transfer audit for Riemann xi

Status: research note; RH OPEN. No Lean build or universal positivity certificate is claimed.

Let F(z)=xi(1/2+sqrt(z)), an entire function by the functional equation, and let M_n be the even moments of the positive Riemann xi kernel in the cosh representation. Set a_n=M_n/(2n)! and F'/F=sum_{n>=0}(-1)^n m_n z^n locally.

## SU141 — exact low-order identities
m_0=M_1/(2M_0).
m_1=(3M_1^2-M_0 M_2)/(12M_0^2).
m_2=(30M_1^3-15M_0 M_1 M_2+M_0^2 M_3)/(240M_0^3).
D_2=m_0 m_2-m_1^2=(15M_1^2 M_2+3M_0 M_1 M_3-10M_0 M_2^2)/(1440M_0^3).
These follow by formal coefficient comparison and exact rational algebra.

## SU142 — obstruction to generic moment transfer
Take the positive probability measure on the squared integration variable with masses 99/100 at 1 and 1/100 at 100. Then M_0=1, M_1=199/100, M_2=10099/100.
Hence m_1=(3*199^2-10099*100)/(12*10000)=-891097/120000.
Thus positivity of the original moment matrices does not imply positivity of the logarithmic moment matrices. This example is not the Riemann kernel. By continuity the obstruction also holds for sufficiently narrow smooth positive approximations of the atoms.

## SU143 — exact variance threshold
Normalize the original positive measure to probability and write X=t^2, mu=E[X]. Then m_1=(2 mu^2-Var(X))/12. Thus m_1 is nonnegative iff Var(X)<=2 mu^2.

## SU144 — sufficient second determinant bound
Cauchy–Schwarz gives M_1 M_3>=M_2^2. Consequently
D_2 >= M_2(15 M_1^2-7 M_0 M_2)/(1440 M_0^3).
In particular M_0 M_2/M_1^2<=15/7 suffices for both m_1>=0 and D_2>=0. This is a sufficient low-order bound, not a universal Hankel certificate.

## SU145 — terminal gate
If all Hankel matrices (m_{i+j}) and shifted Hankel matrices (m_{i+j+1}) are positive semidefinite, the Stieltjes moment theorem supplies a positive measure. Analyticity of F'/F near the origin bounds moment growth exponentially, forcing compact support. The local generating function then equals the Stieltjes transform integral of 1/(1+xz), which extends holomorphically away from the negative real axis. Every zero of F produces a pole of F'/F, so all zeros of F are negative real, implying RH. The positive measure gives a bounded self-adjoint multiplication operator. Atom weights encode pole residues after the reciprocal-variable transformation; spectral multiplicity is not automatically the same as zero multiplicity.

OPEN: prove universal Hankel positivity specifically for the xi kernel. Neither positivity of the original moments nor the finite low-order bounds discharge this gate.

Structural convention: zero in coefficient identities means exact algebraic cancellation, never truncation; formal tails are retained coefficientwise. Formal series do not establish new zeros of the classical zeta function.

---
## Recovered/SU151-SU155-hankel-condensation.md
# SU151–SU155 — Hankel condensation and exact positivity gate

Status: RH OPEN. Continuation of SU141–SU145. No numerical quadrature or Lean certification is claimed.

SU151. Let D_n^(k)=det(m_(i+j+k)) for 0<=i,j<n, with D_0^(k)=1. Desnanot–Jacobi gives D_(n+1)^(k) D_(n-1)^(k+2)=D_n^(k) D_n^(k+2)-(D_n^(k+1))^2. This is a polynomial identity, including singular cases.

SU152. Whenever D_(n-1)^(k+2), D_n^(k), D_n^(k+2) are strictly positive, define q=(D_n^(k+1))^2/[D_n^(k) D_n^(k+2)]. Then D_(n+1)^(k)=D_n^(k) D_n^(k+2)(1-q)/D_(n-1)^(k+2). Strict positivity is equivalent to q<1. Condensation alone does not establish this inequality.

SU153. Finite positivity does not propagate automatically. Take m_0=1,m_1=1,m_2=2,m_3=5,m_4=13. Then D_2^(0)=1, D_2^(1)=1, D_2^(2)=1, D_3^(0)=0. Replacing m_4 by 25/2 gives D_2^(2)=0 and D_3^(0)=-1/2; replacing it by 51/4 gives D_2^(2)=1/2 and D_3^(0)=-1/4. Thus even strict positivity of all three adjacent size-two determinants does not imply positivity at size three. These are abstract sequences, not xi coefficients.

SU154. Exact second determinant criterion from SU141: R=M_0 M_2/M_1^2, S=M_1 M_3/M_2^2. D_2=M_1^2 M_2[15+R(3S-10)]/(1440 M_0^3). Hence D_2>0 iff S>10/3-5/R. No discarded Cauchy–Schwarz remainder. Previous numerical estimates are not used as certified bounds.

SU155. Strict Hankel positivity is equivalent to RH for the xi logarithmic moments. Sufficiency is SU145. For necessity assume RH, and use the genus-zero canonical product for F(z)=xi(1/2+sqrt(z)), of order 1/2. Writing its distinct negative zeros as -r_j, r_j>0, with multiplicities h_j, gives m_n=sum_j h_j/r_j^(n+1). The positive measure sum_j (h_j/r_j) delta_(1/r_j) has infinitely many distinct positive support points, since xi has infinitely many zeros and finite multiplicities. For every nonzero real polynomial p, both integrals of p(x)^2 and x p(x)^2 are strictly positive. Hence both Hankel families are positive definite. This proves equivalence, not RH.

OPEN: prove q<1 or an independent universal positivity criterion for the actual xi moments. No finite determinant test suffices by itself. All displayed zero values are exact algebraic cancellations, not truncations.

---
## Recovered/SU161-SU164-mcore-turan-bridge.md
# SU161–SU164 — M-Core moment bridge
Status: RH OPEN; no Lean build claimed.

Source audit: M-Core commit 720852d9375b74fa6717be2be66492a16c11324d, atk-kernel/ATK/XiMomentos.lean (mom, aXi_pos, hankel, mom_logconvexo), JensenTuran.lean (turan_iff_momentos), ProdutoresTN.lean (hankel_nao_toeplitz). The original integral moments are M_n, not the logarithmic moments m_n of SU125.

SU161. Import the mathematical content of mom_logconvexo: M_(n+1)^2 <= M_n M_(n+2). The positive integral kernel gives M_n>0.

SU162. Bind the missing external analytic premise to Csordas and Varga, Moment Inequalities and the Riemann Hypothesis, Constructive Approximation 4 (1988), 175–198, https://www.math.kent.edu/~varga/pub/paper_161.pdf . Their strict Turan inequality yields R_n=M_n M_(n+2)/M_(n+1)^2 < (2n+3)/(2n+1), invariant under positive scaling and rescaling of the integration variable. This is an analytic literature binding, not an imported Lean proof.

SU163. Combining R_0<3 with SU143 proves m_1>0 unconditionally for the actual xi kernel. Also m_0>0. Exact lower margin m_1=M_1^2(3-R_0)/(12 M_0^2). No numerical approximation needed.

SU164. D_2>0 requires 15+R_0(3 R_1-10)>0. The bounds 1<=R_0<3 and 1<=R_1<5/3 alone do not imply this: R_0=5/2, R_1=6/5 satisfy both bounds but give margin -1. Thus the next gate needs a coupled lower bound, not merely the existing Turan sandwich. Universal logarithmic Hankel positivity remains open; original Hankel positivity and Toeplitz PF2 are distinct. No claim of RH closure. All cancellation values are exact.

---
## SU165-CoupledMomentReduction.md
# SU165 — coupled moment reduction

New deduction from recovered SU154/SU164. For positive integral moments let R=M0 M2/M1² and S=M1 M3/M2². Cauchy–Schwarz gives S≥1. Therefore 15+R(3S−10)≥15−7R. In particular R<15/7 suffices for D2>0, using the exact positive prefactor M1² M2/(1440 M0³) from SU154. Equivalently Var(t²)/E(t²)²<8/7 under the normalized original kernel suffices. At R=15/7, strict S>1 also suffices (strict Cauchy–Schwarz for the positive continuous kernel). This is a sufficient finite-order threshold, not an established estimate for the actual kernel in this note. The threshold does not imply higher Hankel positivity. No Lean compilation or RH claim.


---
# SU174–SU180 — Terminal chain and exact remaining obligation
Tiago Fagliari — Shanti Draconis

SU174. F(w)=xi(1/2+sqrt(w)) is entire of order 1/2 and F(0)>0. Its genus-zero product over zeros lambda counted with multiplicity gives F'/F=sum 1/(w-lambda). The sum of reciprocal absolute zeros converges. Set x_lambda=-1/(4 lambda). SU172 implies |x_lambda|<1. Expansion near zero gives b_j=4 sum x_lambda^(j+1), hence h_jk=4 sum x_lambda^(j+1)(1-x_lambda)^k. Absolute convergence for each fixed j,k follows from summability of |x_lambda|. Conjugation makes these sums real, not necessarily nonnegative.

SU175. Exact obstruction to the universal inequalities: if h_jk>=0 for every j,k, Hausdorff gives a finite positive measure on [0,1] with moments b_j. Its transform G(z)=int (1-zx)^(-1) dmu is analytic on C\[1,infinity). Locally G=F'(-z/4)/F(-z/4). Meromorphic uniqueness excludes every pole off [1,infinity); logarithmic derivative poles cannot cancel because their residues are nonzero. Thus every lambda is negative real. Conversely under RH the spectral formula supplies positive weights 4 x_lambda and h_jk>=0. This is an exact equivalence, not a proof of positivity.

SU176. Under the universal inequalities, the positive spectral measure has infinite support (infinitely many distinct xi zeros). Andreief yields strict positivity of every shifted Hankel determinant.

SU177. SU155 yields RH from this positivity. SU178. ATK.Reformulacoes.rh_iff_certificados transports RH into the universal coefficient Producer. SU179. ATK terminal_of_producer transports that producer to standard Mathlib RiemannHypothesis. SU180. Audit the unconditional theorem only after an independent proof of h_jk>=0 or another independent producer is supplied. No new Lean compilation performed.

The chain is complete as a conditional argument. The sole substantive premise in this route is universal nonnegativity of the spectral sums SU174. FINAL_ROOT remains 0/1. No finite tests or formal transports establish that premise.
