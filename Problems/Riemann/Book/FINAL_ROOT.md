# M-CORE — FINAL_ROOT
Tiago Fagliari — Shanti Draconis

Consolidated research edition: 0/1. Target final edition: 1/1 only after unconditional proof and audit.

---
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
# Independent Mathematical Producer
Tiago Fagliari — Shanti Draconis

Research edition; open obligations are not certified.

---
## Papers/03-IndependentProducer.md
# Independent Producers for the Riemann Hypothesis: Hankel and Gram Routes

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

Define H as universal positivity of both logarithmic Hankel families from Paper II. Define P as for every j natural there exist N and real coefficients c with residualSq N c <= 2^(-j), using the existing ATK.Conditional.Riemann definition. SU155 and ATK.Reformulacoes.rh_iff_certificados imply H iff RH iff P. The proof transports an inhabitant of H into P; it does not construct H. An alternative sufficient condition is a uniform logarithmic majorant D_N<=K/log(N+2), K>=0, whose limit is zero. Historical ConcreteGramLogRate, ExplicitGramRate, ConcreteLogMajorantProducer and UnconditionalProof contain conditional transports. Neither finite Hankel certificates nor finite Gram approximants imply the universal premise. Status: independent producer not established.

---
## UnifiedResearchArticle.md
# Arithmetic Residual Energy, Gram Projections and Logarithmic Capture in the Báez–Duarte Criterion

Tiago Fagliari — Shanti Draconis / M-Core

## Abstract
We consolidate finite Gram projection, arithmetic prefix interpolation, quantitative majorants and certificate transport. The remaining unconditional approximation theorem is open. This manuscript does not claim a proof of RH.

## 1. Classical model
In L²(0,∞), let chi=1_(0,1), rho_k(x)={1/(kx)}, and D_N=inf_c ||chi-sum_{k=1}^N c_k rho_k||². The Báez–Duarte criterion identifies RH with D_N→0. Finite Gram positivity follows from the jumps at reciprocal integers; the normal equations give D_N=1-bᵀG⁻¹b. Here b_k=(log k+1−gamma)/k.

## 2. Restricted arithmetic realization
Set phi_k(m)=(m mod k)/k, w_m=1/[m(m+1)]. These are the cell values of rho_k−rho_1/k. The restricted distance tends to zero iff the full distance does: subtract the tail coefficient A=sum c_k/k times rho_1 from any full approximant; |A| is bounded by the full residual norm because the tail is A/x. The resulting error is at most (1+||rho_1||) times the full error norm.

## 3. Finite constrained producer
For prefix n and K≥n+1, the functions −phi_k+(n+1)/k phi_(n+1) equal floor(m/k) for m≤n. Together with phi_(n+1) they span the prefix coordinates by triangularity. A fixed right inverse T_n of prefix evaluation P_n therefore exists. Correcting the optimal restricted approximant f_K by T_n P_n(1−f_K) gives zero prefix error and squared error ≤(1+||T_n||||P_n||)² D_K^restricted. See ConstrainedProducer.md and AsymptoticProducer.md. For coefficients c, the tail after M is bounded by (1+||c||_1)²/(M+1).

## 4. Universal endpoint
For any nonnegative decreasing distance sequence, convergence to zero is equivalent to attaining every positive dyadic threshold. Finite optimal coefficients then give the universal certificate proposition U: forall j, exists N,c, residualSq N c ≤ 2^(-j). ATK.Reformulacoes.rh_iff_certificados transports U to classical RH. This does not establish U.

## 5. Recovered routes
A: ExplicitGramRate identifies the concrete Gram residual and transports an all-N bound K/log(N+2).
B: BCFExplicitLogBounds combines three logarithmic bounds; the bounds are required inputs.
C: ExplicitCoefficientProducer consumes a coefficient table with vanishing L² error.
MaterialRecovery (7 Oct 2026) composes these three routes. The logarithmic bound is sufficient, not asserted necessary for RH. Weighted modular FAR decay is another candidate; its concrete cancellation estimate remains open.

## 6. Exact obstruction and research boundary
Finite certificates, including the historical Arb N=256 enclosure, do not establish arbitrary precision. Raw Möbius prefix plus constant correction is obstructed by Mertens oscillation (FirstBlockObstruction.md). The constrained diagonal construction removes the finite prefix issue but its universal index existence remains equivalent to zero distance. No new analytic estimate establishing U is obtained here.

## 7. Formalization and reproducibility
Historical sources are in Formalization/Riemann/Recovered/Archive; archive files are not compiled modules. UniversalCertificateEndpoint.lean imports ATK.Reformulacoes. Railway branch research/shanti-railway-20261208 commit bfba06a408ba3b2acad4237c2643d2e0333f6b40 schedules its kernel audit. This audit is conditional transport, not a proof of U. Cross-namespace bridges require matching definitions before integration.

## References
L. Báez-Duarte, A strengthening of the Nyman–Beurling criterion for the Riemann hypothesis (2003).
J.-F. Burnol, A lower bound in an approximation problem involving the zeros of the Riemann zeta function (2002).
Historical source: atk-riemann-public@fe83a2cc3b1106a0f0851c8844ef2e0bf25e29db, branches/m-core-riemann/atk_rh-material-recovery-20261007.
Status: research manuscript; unconditional producer OPEN; independent FINAL_ROOT 0/1.

## MCNF–CEZ and Jensen–Toeplitz extensions

The external-zero family ZE is empty iff RH. Strict transverse contraction and well-founded descent are alternative sufficient conditions, not established producers. A hypothetical quartet ±a±ib gives the quadratic in w=z² with discriminant −16a²b². The historical ATK.ClosedMath.Jensen.rh_iff_Theta identifies RH with all zeros of Theta being negative real. For ordinary Taylor coefficients a_n, the Pólya-frequency criterion (Edrei) gives a sufficient condition: every finite minor of (a_{j-i}) is nonnegative, with a_k=0 for k<0. Entirety removes poles from the Edrei representation. The factorial-normalized coefficients gamma_n=n!a_n instead enter Jensen polynomials. The historical theorem tp_a_nao_passa_gamma exhibits (1+X)^3: the order-three minor is 10 for a and −3 for gamma. Thus total positivity cannot be transported through factorial normalization. The universal Toeplitz minor inequality for the actual Theta remains open; finite minors or moment log-convexity do not suffice. No independent RH claim.

## Recovered moment and Hankel research (SU141–SU165)
Historical source: M-Core 43000a9c32f26d8c22da1accce20c53384cecb67, XiMomentos, TuranDispersao, ProdutoresTN, TruncamentoToeplitz, JensenPolya; exact source snapshots in Formalization/Riemann/Recovered/Archive. Numerical programs jensen.py and grupo3.py and dependencies edrei.py, dbn.py are archived under Numerics/Historical. The programs test finite orders, not certified universal inequalities. SU154 gives D2=M1² M2/(1440 M0³) [15+R(3S−10)] with R=M0 M2/M1², S=M1 M3/M2². SU165 proves the sufficient threshold 7R<15 using S≥1 and R≥0. Lean source CoupledMoment.lean formalizes the algebraic implication, pending compilation. The actual kernel threshold and universal Hankel positivity remain to be certified. Historical literature binding for strict Turan: Csordas and Varga, Constructive Approximation 4 (1988), 175–198. No independent RH proof claimed.

---
## HistoricalProducerDAG.md
# Historical producer DAG
Recovered sources in Formalization/Riemann/Recovered/Archive.
## Classical lane
ExplicitGramRate / BCFExplicitLogBounds / ExplicitCoefficientProducer -> MaterialRecovery -> DN decay -> ATK.Reformulacoes -> IndependentTerminal.
## Arithmetic lane
ATKIBagchi.residualSq_coefBD -> DN_succ_le -> rh_of_texto_eps. Input: arbitrary precision arithmetic approximation.
## Weighted lane
BDTaxaPiso -> BDSemPotencia -> BDTaxaTeta.rh_iff_comTaxa_perto. Input: for every epsilon>0 a sigma in (1/2,min(1,1/2+epsilon)) with ComTaxa sigma.
BDPisoExato.rh_iff_taxa_um gives alternative input TaxaDN (3/4) (1/2). TaxaDN uses all strictly smaller exponents, not necessarily endpoint big-O.
BDMonoide generalizes the spectral obstruction to L-function classes; RetaBoa and rate hypotheses are not supplied by the composition.
## Compact lane
Regions.rh_iff_certificado: positive lower bounds on every compact K_n. Finite meshes alone do not give universal existence.
## External lane
FinalExternalCertificate.FINAL_EXTERNAL_ROOT takes VanishingProducer and EndpointBridge; historical state CLOSED_CONDITIONAL, materialProducerGaps=1, rhClaims=0. Not an independent classical proof.
## Provenance
M-Core@43000a9c32f26d8c22da1accce20c53384cecb67: BDSemPotencia, BDMonoide, BDTaxaTeta.
M-Core@b6d3c2a1826ff234a41a7fa31dd522a0116485f1: BDPisoExato.
M-Core@aa0bc8d249305620fc37498f6c6efe5974ea159a: ATKIBagchi.
mvei-formal-public@4776e29fe3db431657195f2d376145e1b23859ca: FinalExternalCertificate.
## Status
All lanes are alternative sufficient inputs, not independent partial proofs whose conjunction supplies a missing input. No unconditional producer found. Archive sources not newly compiled. Search of indexed code and selected historical commits is not exhaustive across all branches. Independent FINAL_ROOT 0/1.

---
## FirstBlockObstruction.md
# MC-RH-023 — First-block obstruction
Status: proof in text, not Lean-certified. Uses classical existence of a critical-line zeta zero (Hardy's theorem), not RH.

Let I_N={N+1,...,2N+1}, a_N=mean_{m in I_N} M(m), V_N=Σ_{m in I_N}(M(m)-a_N)^2. Claim: V_N is not o(N²).

Suppose otherwise. For K=floor(3N/2), both overlaps I_N∩I_K and I_K∩I_{2N} have cardinality comparable to N. For any overlapping blocks I,J with means a,b, averaging the constant a-b over the overlap and using Cauchy-Schwarz yields |a-b|≤sqrt(V_I/|I∩J|)+sqrt(V_J/|I∩J|). Thus a_{2N}-a_N=o(sqrt N). Along N=2^j, telescoping and summing a geometric series gives a_{2^j}=o(2^{j/2}): split the increments at a fixed index after which each is bounded by epsilon times 2^{j/2}, then let epsilon→0.

Consequently Σ_{m=N+1}^{2N} M(m)^2≤V_N+(N+1)a_N²=o(N²) along dyadic N. Equivalently the integral of M(x)^2 over [N+1,2N+1] is o(N²).

For s=σ+it, F(s)=∫_1^∞ M(x)x^{-s-1}dx converges locally uniformly for σ>1/2 by dyadic Cauchy-Schwarz. For σ>1, partial summation gives F(s)=1/(sζ(s)). The identity theorem gives sζ(s)F(s)=1 throughout σ>1/2 except s=1. In particular there are no zeros in that open half-plane under the supposition.

Fix a critical-line zero s0=1/2+it0. For 0<δ≤1, the absolute integral on the jth dyadic block is bounded by ε_j 2^{-jδ}, with ε_j→0, by the same Cauchy-Schwarz bound uniformly in δ. Hence δ|F(s0+δ)|→0: split off finitely many blocks and bound the remainder by sup_{j≥J} ε_j δ/(1−2^{-δ}), then let J→∞. But the reciprocal 1/(sζ(s)) has a pole at s0 of integer order at least one, so δ|F(s0+δ)| cannot tend to zero. Contradiction.

For any real constant C_N, Σ_{I_N}|M(m)+C_N|²≥V_N. Since weights 1/[m(m+1)] are bounded below by 1/[(2N+1)(2N+2)] on I_N, the first-block energy cannot tend to zero for any such constant correction. In particular the MC-RH-019 raw Mobius prefix with one compensating coefficient fails the MC-RH-020 convergence target. This is an obstruction to that candidate, not to RH or optimal Gram approximation. Distributed corrections or a different coefficient family are required. No novelty claim.

---
## PeriodicResidualCapture.md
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

---
## QuartetDiscriminant.md
# Quartet discriminant and transverse obstruction

Let F(z)=xi(1/2+z). For an off-axis nonreal zero a+ib with ab != 0, evenness and conjugation give the quartet ±a±ib. Its monic factor P(z)=z^4+2(b²−a²)z²+(a²+b²)² divides F in the ring of entire functions (removable singularities). Writing w=z² gives Q(w)=w²+2(b²−a²)w+(a²+b²)², whose discriminant is −16a²b²<0. Hence the quartet cannot occur if every such real quadratic factor of the centered even xi function has nonnegative discriminant. Conversely RH implies every monic real quadratic divisor of G(w), F(z)=G(z²), has real nonpositive roots, hence nonnegative discriminant. The converse criterion also requires exclusion of positive real roots, already provided by absence of real nontrivial zeta zeros. This is an exact algebraic obstruction, not a proof of discriminant positivity. Symmetry and positive coefficients alone do not imply positivity of the discriminant: a=1/4,b=1 is a counterexample. No new kernel audit; FINAL_ROOT 0/1.

---
## MinimalExternalZero.md
# Minimal external zero: MCNF descent frontier

Assume the classical RH fails and let E be the nontrivial off-critical zeros. Choose any s0 in E. The nontrivial zeros with |Im s| <= |Im s0| form a finite set: they lie in a compact rectangle, and the completed xi function is entire and not identically zero. The intersection with E is nonempty and finite, so |Im s| attains its minimum on E. Functional equation and conjugation preserve absolute height, so their orbit cannot provide strict descent. A sufficient new analytic lemma is: for every s in E there exists t in E with |Im t| < |Im s|. This contradicts the attained minimum and implies RH. Unlike descent on floor(|Im s|), it allows decreases within the same integer band. The lemma is equivalent to RH by vacuity in the reverse direction and remains unproved. No new Lean audit. Historical dependencies: ATK.CEZ.externos_em_pares, ATK.FechamentoO1 finite-zero lemmas, ATK.Projetores.descida. Independent terminal 0/1.

---
# Lean Terminal Audit
Tiago Fagliari — Shanti Draconis

Research edition; open obligations are not certified.

---
## Papers/04-FinalRoot.md
# FINAL_ROOT: A Dependency-Explicit Terminal for the Riemann Hypothesis

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

The target is the standard Mathlib RiemannHypothesis. Paper I supplies a finite certificate protocol, Paper II an equivalent universal Hankel condition, Paper III a transport to the common coefficient producer. The terminal theorem is Producer -> RiemannHypothesis, already represented in UnconditionalProof.lean. To obtain an unconditional theorem one must supply a proof of Producer without RH or an equivalent unproved premise. The historical GlobalFinalRootAudit records conditional status. The terminal counter is 0/1, not 1/1. Acceptance requires compilation and inspection of transitive axioms of the unconditional theorem, not just of the conditional implication. No new build is claimed.

## UnconditionalProof.lean
```lean
import ATK.MCNFFalta
import ATK.MCNFParameterRecovery
import ATK.ClosedMathCEZ
import ATK.ClosedMathToro
import ATK.EspectroToro
import ATK.Projetores
import ATK.JensenTuran
import ATK.GramExato
import ATK.Reformulacoes
import ATK.RHTerminal
import ATK.ZeroClasses.Unilateral
import ATK.ZeroClasses.PontesRH

/-!
# Unified independent RH endpoint
All historical routes are alternatives, not additional obligations.
Gram certificates, compact Euler–Maclaurin exclusion, height induction,
and unilateral Mertens bounds converge on the classical proposition.
The sole canonical outstanding obligation is Producer.
No independent inhabitant is established here.
-/
namespace MCore.RH.UnconditionalProof

def Producer : Prop :=
  ∀ j : ℕ, ∃ N : ℕ, ∃ c : Fin N → ℝ,
    ATK.Conditional.Riemann.residualSq N c ≤ (1 / 2 : ℝ) ^ j

theorem producer_iff_rh : Producer ↔ _root_.RiemannHypothesis :=
  ATK.Reformulacoes.rh_iff_certificados.symm

theorem terminal_of_producer (h : Producer) : _root_.RiemannHypothesis :=
  producer_iff_rh.mp h

theorem merge_alternative (P : Prop) (transport : P → _root_.RiemannHypothesis)
    (h : P) : Producer :=
  producer_iff_rh.mpr (transport h)

-- Recovered concrete transports:
-- ATK.RHTerminal.rh_iff_criterioEM / rh_iff_delta (check namespace).
-- ATK.ZeroClasses.PontesRH.passo_iff_rh
-- ATK.ZeroClasses.Unilateral.rh_of_mertens_le / rh_of_mertens_ge
-- Historical source snapshots in Recovered/Archive.
-- No proof of Producer, no independent final_root, no new kernel audit.
/-- Alternative routes are sufficient individually, not jointly. -/
theorem FINAL_ROOT_of_routes {P Q R S T U : Prop}
    (hp : P → _root_.RiemannHypothesis)
    (hq : Q → _root_.RiemannHypothesis)
    (hr : R → _root_.RiemannHypothesis)
    (hs : S → _root_.RiemannHypothesis)
    (ht : T → _root_.RiemannHypothesis)
    (hu : U → _root_.RiemannHypothesis)
    (h : P ∨ Q ∨ R ∨ S ∨ T ∨ U) : _root_.RiemannHypothesis := by
  rcases h with h | h | h | h | h | h
  · exact hp h
  · exact hq h
  · exact hr h
  · exact hs h
  · exact ht h
  · exact hu h

/-- MCNF strict-cycle elimination for any covered bad configuration. -/
theorem eliminate_family {A : Type*} (bad : A → Prop) (d : A → ℝ)
    (positive : ∀ x, bad x → 0 < d x)
    (cycle : ∀ x, bad x → ∃ q : ℝ, q < 1 ∧ d x ≤ q * d x) :
    ∀ x, ¬ bad x := by
  intro x hx
  obtain ⟨q, hq, hc⟩ := cycle x hx
  have hz := ATK.MCNF.strict_cycle (le_of_lt (positive x hx)) hq hc
  exact (ne_of_gt (positive x hx)) hz

def externalEnergy (s : ℂ) : ℝ := (s.re - 1 / 2)^2

theorem externalEnergy_pos {s : ℂ} (hs : s ∈ ATK.CEZ.ZE) :
    0 < externalEnergy s := by
  have hn : s.re ≠ 1 / 2 := hs.2
  unfold externalEnergy
  exact sq_pos_of_ne_zero (sub_ne_zero.mpr hn)

def ExternalCycle : Prop :=
  ∀ s ∈ ATK.CEZ.ZE, ∃ q : ℝ, q < 1 ∧
    externalEnergy s ≤ q * externalEnergy s

theorem rh_of_externalCycle (h : ExternalCycle) : _root_.RiemannHypothesis := by
  apply ATK.CEZ.rh_iff_externa_vazia.mpr
  rw [Set.eq_empty_iff_forall_notMem]
  exact eliminate_family (fun s => s ∈ ATK.CEZ.ZE) externalEnergy
    (fun _ hs => externalEnergy_pos hs) h

theorem externalCycle_iff_rh : ExternalCycle ↔ _root_.RiemannHypothesis := by
  constructor
  · exact rh_of_externalCycle
  · intro h s hs
    have he := ATK.CEZ.rh_iff_externa_vazia.mp h
    rw [he] at hs
    exact False.elim hs

/-- A natural-valued descent on genuine external zeros suffices. -/
def ExternalDescent : Prop :=
  ∃ h : ATK.CEZ.ZE → ℕ, ∀ x, ∃ y, h y < h x

theorem rh_of_externalDescent (h : ExternalDescent) : _root_.RiemannHypothesis := by
  obtain ⟨rank, step⟩ := h
  have hempty := ATK.Projetores.descida rank step
  apply ATK.CEZ.rh_iff_externa_vazia.mpr
  rw [Set.eq_empty_iff_forall_notMem]
  intro s hs
  exact hempty.false ⟨s, hs⟩

theorem producer_of_mcnf_routes (h : ExternalCycle ∨ ExternalDescent) : Producer := by
  apply producer_iff_rh.mpr
  rcases h with hc | hd
  · exact rh_of_externalCycle hc
  · exact rh_of_externalDescent hd

def ThetaNegativeZeros : Prop :=
  ∀ x : ℂ, ATK.ClosedMath.Jensen.Theta x = 0 →
    x.im = 0 ∧ x.re < 0

theorem theta_iff_producer : ThetaNegativeZeros ↔ Producer :=
  ATK.ClosedMath.Jensen.rh_iff_Theta.symm.trans producer_iff_rh.symm

theorem producer_of_theta (h : ThetaNegativeZeros) : Producer :=
  theta_iff_producer.mp h

end MCore.RH.UnconditionalProof

#print axioms MCore.RH.UnconditionalProof.producer_iff_rh
#print axioms MCore.RH.UnconditionalProof.terminal_of_producer
#print axioms MCore.RH.UnconditionalProof.merge_alternative

#print axioms MCore.RH.UnconditionalProof.FINAL_ROOT_of_routes

#print axioms MCore.RH.UnconditionalProof.eliminate_family

#print axioms MCore.RH.UnconditionalProof.externalCycle_iff_rh

#print axioms MCore.RH.UnconditionalProof.rh_of_externalDescent
#print axioms MCore.RH.UnconditionalProof.producer_of_mcnf_routes

#print axioms MCore.RH.UnconditionalProof.theta_iff_producer

```

## CoupledMoment.lean
```lean
import Mathlib
namespace MCore.RH.CoupledMoment
theorem margin_pos (R S : ℝ) (hR : 0 ≤ R) (hS : 1 ≤ S)
    (h : 7 * R < 15) : 0 < 15 + R * (3 * S - 10) := by
  have hp : 0 ≤ R * (S - 1) := mul_nonneg hR (sub_nonneg.mpr hS)
  nlinarith
theorem determinant_pos (M0 M1 M2 R S : ℝ)
    (h0 : 0 < M0) (h1 : 0 < M1) (h2 : 0 < M2)
    (hR : 0 ≤ R) (hS : 1 ≤ S) (h : 7 * R < 15) :
    0 < (M1^2 * M2 / (1440 * M0^3)) * (15 + R * (3*S-10)) := by
  exact mul_pos (by positivity) (margin_pos R S hR hS h)
end MCore.RH.CoupledMoment
#print axioms MCore.RH.CoupledMoment.determinant_pos

```

Audit requirement: compile exact sources, inspect transitive axioms, prove unconditional producer. No build performed in this revision.


---
# SU174–SU180 — Terminal chain and exact remaining obligation
Tiago Fagliari — Shanti Draconis

SU174. F(w)=xi(1/2+sqrt(w)) is entire of order 1/2 and F(0)>0. Its genus-zero product over zeros lambda counted with multiplicity gives F'/F=sum 1/(w-lambda). The sum of reciprocal absolute zeros converges. Set x_lambda=-1/(4 lambda). SU172 implies |x_lambda|<1. Expansion near zero gives b_j=4 sum x_lambda^(j+1), hence h_jk=4 sum x_lambda^(j+1)(1-x_lambda)^k. Absolute convergence for each fixed j,k follows from summability of |x_lambda|. Conjugation makes these sums real, not necessarily nonnegative.

SU175. Exact obstruction to the universal inequalities: if h_jk>=0 for every j,k, Hausdorff gives a finite positive measure on [0,1] with moments b_j. Its transform G(z)=int (1-zx)^(-1) dmu is analytic on C\[1,infinity). Locally G=F'(-z/4)/F(-z/4). Meromorphic uniqueness excludes every pole off [1,infinity); logarithmic derivative poles cannot cancel because their residues are nonzero. Thus every lambda is negative real. Conversely under RH the spectral formula supplies positive weights 4 x_lambda and h_jk>=0. This is an exact equivalence, not a proof of positivity.

SU176. Under the universal inequalities, the positive spectral measure has infinite support (infinitely many distinct xi zeros). Andreief yields strict positivity of every shifted Hankel determinant.

SU177. SU155 yields RH from this positivity. SU178. ATK.Reformulacoes.rh_iff_certificados transports RH into the universal coefficient Producer. SU179. ATK terminal_of_producer transports that producer to standard Mathlib RiemannHypothesis. SU180. Audit the unconditional theorem only after an independent proof of h_jk>=0 or another independent producer is supplied. No new Lean compilation performed.

The chain is complete as a conditional argument. The sole substantive premise in this route is universal nonnegativity of the spectral sums SU174. FINAL_ROOT remains 0/1. No finite tests or formal transports establish that premise.


---
# SU186 — Integrated FINAL_ROOT attack: exact kernel sign identity
Let F(w)=xi(1/2+sqrt(w))=integral Phi(t) cosh(t sqrt(w)) dt with the correctly scaled positive xi kernel (normalization immaterial). Write K(w,t)=cosh(t sqrt(w)), L=partial_w K, with removable value L(0,t)=t^2/2. Superexponential decay permits differentiation and Fubini on compact sets.
For w=u+iv define E(w)=-Im(F'(w) conjugate(F(w))). Then
E(w)= -1/2 integral integral Phi(t)Phi(s) Im(L(w,t) conjugate(K(w,s))+L(w,s) conjugate(K(w,t))) dt ds.
This is an unconditional exact identity. If E(w)>=0 for every v>0, SU185 excludes all nonreal zeros, hence RH. Conversely RH implies E(w)>=0 by the canonical product away from zeros and continuity at zeros.
A pointwise positivity argument for the symmetrized integrand cannot work universally: on the diagonal t=s>0, w=-a^2+i v, the individual cosh kernel has only negative real zeros and its logarithmic derivative has the desired sign, but this diagonal fact does not establish cross-term positivity. In fact take w=-a^2 and expand in v: the coefficient of E for a two-atom kernel is F'(w)^2-F(w)F''(w). Positive atomic kernels need not have only negative real zeros: cosh(sqrt(w))+2 cosh(2 sqrt(w)) has cosh(sqrt(w)) roots of 4 y^2+y-2=0, both in [-1,1], but 3 cosh(sqrt(w))+cosh(2 sqrt(w)) has roots of 2 y^2+3y-1=0, one less than -1. Thus its F has nonreal zeros, disproving universal positivity for positive kernels. The xi-specific arithmetic structure is essential.
No independent sign estimate established. No Lean compilation. FINAL_ROOT 0/1.


# SU187 — Unconditional regional spectral sign
For conjugate zeros a±ib, put d=u-a. Their contribution to -Im(F'/F) is 2v(d²+v²-b²)/[(d²+(v-b)²)(d²+(v+b)²)]. For v>0 it is negative only inside the disk centered at a of radius |b|, excluding poles. With a=δ²-γ²,b=2δγ and |δ|<1/2, a+|b|=2δ²-(|γ|-|δ|)²<1/2. Hence for u>=1/2,v>0 every conjugate pair contributes strictly positively. Real zeros contribute v/|w-lambda|²>0. Absolute convergence follows from the genus-zero product; the region contains no poles by the same bound. Since xi has zeros, the sum is strictly positive, and E(w)>0 there. Global sign remains open. Lean source SU187 formalizes finite algebra only, not the analytic sum. Compilation status pending.


## Editorial closure and certification ledger
Mathematical validity, formal verification and institutional recognition are separate. See [logical audit](../../../Foundations/MillenniumLogicalAudit.md) and [Lean audit](../../../Formalization/Foundations/MillenniumLogicalAudit.lean). Regional sign proof: [SU187](../SU187-RegionalSpectralSign.md); [algebraic Lean source](../../../Formalization/Riemann/SU187.lean). Execution source: https://github.com/ShantiDraconis/M-Core/commit/f1af30bb94ec3091ca24c0b92132e240891867b7 . Railway source connected; compilation results pending. Editorial edition closed with explicit open global sign obligation; independent RH certificate 0/1. No institutional recognition required for mathematical derivability.


# SU188 — Height-dependent regional extension
Assume an independently established zero-free height bound |gamma|>=T>=1/2 for every nontrivial zero. With |delta|<=1/2, a+|b|=2delta²-(|gamma|-|delta|)² <= 1/2-(T-1/2)². The SU187 pair formula therefore gives E(w)>0 for Im w>0 and Re w>=1/2-(T-1/2)². This is a conditional quantitative extension on the height bound, not RH. No specific numerical T certified here. Railway deployment 07a7e743-61dc-4b8f-9717-0fc707631fd8 reports SUCCESS and Lean 4.34.1 startup, but no theorem audit marker observed in the retrieved logs.

# SU189 — Recovered disk transport and global sign dependencies
Historical source M-Core@43000a9c32f26d8c22da1accce20c53384cecb67: ATK/DeltaCertificado.lean, ATK/RHTerminal.lean, ATK/ZeroClasses/LagariasHadamard.lean (under atk-kernel). The last source explicitly takes hRH in Lg_sob_RH and Lg_pos; positividade_iff_RH is an equivalence, not an inhabitant of either side.
Disk transport: for |s-c|<=r, |(s-1/2)^2-(c-1/2)^2|<=r(2|c-1/2|+r), by factoring the difference and the triangle inequality. A zero-free disk in s gives zero exclusion on its exact image under the square map for F, since F((s-1/2)^2)=xi(s). The enclosing disk is not necessarily zero-free. DeltaCertificado concerns K5 only, not all external disks.
Global sign remains open in recovered sources. Railway deployment 07a7e743 logs show 8908/8908 cache downloads, last reported decompression 342, no theorem markers verified. Do not restart or duplicate this deployment solely for recovery.


# SU190 — Generalized zero recovery
Integrates SU189 with historical ATK/MCNFFalta.lean and ATK/MCNFParameterRecovery.lean (M-Core@43000a9c32f26d8c22da1accce20c53384cecb67).
For analytic germs f,g at c, not identically zero, write f=(z-c)^m u, g=(z-c)^n v with u(c)v(c) != 0. Their quotient has order m-n: removable zero if m>n, nonzero limit u(c)/v(c) if m=n, pole if m<n. Identically zero denominator requires separate treatment. This resolves analytic 0/0 locally, not arbitrary limits.
For w=(s-1/2)^2, w-w0=(s-s0)(s+s0-1). At s0 != 1/2 the second factor is nonzero, so multiplicity of xi at s0 equals multiplicity of F at w0. At s0=1/2 the order doubles under pullback. No external zero can be discarded by changing its class.
NULL, None, Undefined, NaN and proof holes are distinct tagged families, not classical real or complex numbers. Refinement of admissible sets may produce a unique witness only when existence and uniqueness are proved. Empty admissible sets do not provide witnesses. Asymptotic zero, interval containing zero, and exact zero are distinct. Other indeterminate forms require path/domain and rate information; no universal assigned value.
Open: unconditional exclusion of external xi zeros, global spectral sign, formalization and kernel audit of this chapter.


# SU191 — Parameter recovery audit
Recovered exact historical sources at M-Core@43000a9c32f26d8c22da1accce20c53384cecb67 under atk-kernel/ATK: MCNFParameterRecovery (blob 5a5d642ede4248f9db5dc8ceb92b1ab4c3d36637), MCNFFalta (e25876bb6d889483212d4d31d515ba9644c9dd12), Projetores (403784595806f2961fb327579f2b5441be9b58d2), GramExato (d125bd8c16bff1d905cac5fd1291e2ac4bb29d31), ProdutoresTN (4ddddbf711ace8fcdecce909955241543af0b575), ZeroClasses/LagariasHadamard (f441e4451fe8d12e0de43fe5ce55d5f12443ac54).
For real linear systems A x=e with 2x2 A, nonzero determinant gives unique Cramer recovery. If determinant zero and A nonzero, compatibility is equivalent to both augmented 2x2 minors vanishing; compatible systems have an affine line of solutions. If A=0, compatibility requires e=0, then every vector is a solution. This completes the rank classification for two linear parameters, not universal nonlinear recovery.
For a conjugate spectral pair a±ib, the original centered coordinates satisfy delta²=(sqrt(a²+b²)+a)/2 and gamma²=(sqrt(a²+b²)-a)/2, 2delta gamma=b. Thus the unordered symmetry orbit and absolute horizontal displacement are exactly recoverable, even when b=0. RH requires delta=0 for genuine nontrivial zeros, not merely recoverability.
MCNFFalta.exclusion_of_complete_empty requires both coverage and emptiness; Projetores.descida requires an actual descending witness. GramExato.residual route needs uniform gain, and ProdutoresTN.kernel_of_rh and LagariasHadamard.Lg_pos explicitly assume RH. No independent global sign proof found.
Railway deployment 07a7e743: logs at 2026-12-10 00:53:38 UTC confirm all 8908 files decompressed and cache executable 42/42 built. No SU187 or MillenniumLogicalAudit theorem marker observed. No new deployment.


# SU192 — Quartet symmetry and interdisciplinary transient spectra
Established: zeta nontrivial zeros are invariant under conjugation and s -> 1-s. A nonreal off-critical zero would produce four distinct points; a critical zero gives a two-point orbit. Existence of off-critical zeta zeros is not established.
For a real Hamiltonian matrix A satisfying A^T J + J A=0 with invertible J, A is similar to -A^T, so its spectrum is invariant under negation and conjugation. This supplies genuine quartet examples in Hamiltonian dynamics, including orbital stability models, but not a spectral identification with xi.
Example A=diag(B,-B^T), B=[[a,-b],[b,a]], has eigenvalues ±a±ib. Its characteristic polynomial is z^4+2(b²-a²)z²+(a²+b²)², matching the algebraic quartet factor in centered xi. This is an algebraic analogy, not a zeta zero certificate.
For a stable mode exp((-k+i omega)t), k>0, amplitude lifetime is 1/k and energy lifetime 1/(2k). A Hamiltonian quartet with nonzero real part also has growing modes; not all quartet modes decay. Fixed zeros of a fixed entire function do not have temporal lifetimes. A time-dependent family F_t would require a separate model.
Research domains: atomic resonances, quantum decay, Hamiltonian orbital stability, spacecraft control, electromagnetic/acoustic transmission, naval dynamics, cosmological perturbations, black-hole quasinormal modes, biological oscillations, signal processing. These are candidate comparative domains, not a verified bibliography or evidence of actual off-line zeta zeros.
Required bridge: an independently justified spectral identification preserving zeros and multiplicities, plus proof of the relevant operator properties. No such bridge established here. RH certificate remains 0/1. No Lean compilation performed for SU192.


# SU193 — Critical-axis tolerance and asymptotic concentration
Research hypothesis (not established): for every nontrivial zero rho=1/2+delta+i gamma, |delta|<=epsilon(|gamma|), with epsilon(T)->0. This is weaker than RH; finitely many off-line quartets would not contradict it. The center 1/2 follows exactly from s->1-s, not from Euler's identity exp(i theta)=cos theta+i sin theta or Euler's constant. No omitted tolerance in the classical RH statement has been demonstrated.
Quartet coordinates give |delta|<=epsilon iff sqrt(a²+b²)+a<=2epsilon², where a=delta²-gamma², b=2delta gamma. For gamma nonzero, equivalently |b|<=2|gamma|epsilon. A relative angular deviation can tend to zero even with fixed nonzero delta, so angular concentration does not establish horizontal concentration.
Physical tolerances, finite resolution, damping, orbital control and phase errors are comparative models, not evidence for the zeta hypothesis without an arithmetic spectral bridge. A possible model epsilon(T)=C/(1+T)^p with C,p>0 is a conjectural envelope only.
Exact closure criterion: if for each fixed genuine zero and every n>=1 one proves |delta|<=1/n, then delta=0 by the Archimedean property. This quantifier order differs from a bound shrinking only as height tends to infinity. No Lean compilation or independent RH proof in this chapter.


# SU195 — Universal tolerance reduction and obstruction
For a genuine nontrivial zero rho, D=(Re rho-1/2)^2<1/4. Let U_n=1/[4(n+1)^4]. U_{n+1}/U_n=((n+1)/(n+2))^4. A sufficient arithmetic step is D<=U_n implies D<=U_{n+1} for the same genuine zero. Induction and U_n->0 yield RH. This step is not established.
Exact geometric reformulation: for w=a+ib=(rho-1/2)^2, D<=e² iff a<=e² and b²<=4e²(e²-a), for e>0. Proof: sqrt(a²+b²)+a<=2e² iff sqrt(a²+b²)<=2e²-a; squaring under the nonnegative RHS gives the stated inequality. Thus the target is exclusion outside nested parabolic regions, whose intersection is the nonpositive real axis. This is equivalent to RH when applied to all genuine zeros.
Unconditional relative bound: |b|/|w|=2|delta gamma|/(delta²+gamma²)<=1/|gamma| for gamma!=0, using |delta|<1/2. Angular concentration does not imply absolute horizontal concentration. Example delta=1/4, gamma=n gives relative bound tending to zero while D=1/16. These are hypothetical coordinates, not zeta zeros.
No independent arithmetic contraction established. No new deployment or Lean certification in this step.


# SU197 — Symmetric hyperdecimal families
Model in a hyperreal field with positive infinitesimal eta=10^(-H), H an infinite hyperinteger. L=4/9+5 eta/9, M=1/2-4 eta. L<=M since eta<1/82. Reflection gives 1-M=1/2+4 eta and 1-L=5/9-5 eta/9. I=[L,M] union [1-M,1-L] is reflection invariant; equivalently 4 eta<=|x-1/2|<=1/18-5 eta/9. Its set of standard parts is [4/9,5/9], including 1/2. For any gamma the four formal coordinates x±i gamma and (1-x)±i gamma preserve quartet symmetry. This is a model of admissible coordinates, not a theorem that they are zeta zeros. The classical zero definition is unchanged. The interval excludes the exact center in the hyperreal model; it does not describe all classical zeros, since critical zeros exist. The standard-part interval is not a proved zero-free bound. No Lean compilation performed.


# SU198 — Standard-part zero correspondence and local rigidity
Let F be an entire nonzero function and *F its nonstandard extension. For finite hypercomplex z, continuity gives st(*F(z))=F(st(z)). Thus *F(z) infinitesimal iff F(st(z))=0. This includes xi. Conversely each standard zero lifts to itself.
Local rigidity: if F(r)=0 with multiplicity m, F(r+h)=h^m g(r+h), g(r)!=0. By continuity there exist c,R>0 such that |g(r+h)|>=c for |h|<R. Transfer gives |*F(r+h)|>=c|h|^m for infinitesimal h. Hence an exact hypercomplex zero infinitely close to a standard zero must equal that zero. Nonzero infinitesimal shifts give infinitesimal residuals, not exact zeros.
Consequently finite exact hypercomplex zeros of xi are precisely embedded classical zeros. Exclusion of macroscopic horizontal deviations for all finite approximate zeros is equivalent to classical RH: forward direction uses constant lifts, reverse uses standard-part correspondence. No exclusion of classical off-line zeros follows solely from the decimal family or continuity. Infinite-height hypercomplex points require separate analysis.
Analytic proof recorded; no Lean compilation or unconditional RH certificate.


# SU199 — Transient truncation zeros and persistence obstruction
Assume entire approximants F_N converge locally uniformly to xi. If zeros z_N converge to finite z, then xi(z)=0. Conversely if xi has an off-critical zero r of multiplicity m, choose a closed disk around r disjoint from the critical line with no other zeros and nonzero boundary. Uniform convergence and Rouche imply every sufficiently large N has exactly m zeros there counted with multiplicity. Thus a genuine external zero cannot be permanently erased by a locally uniformly convergent truncation. Individual roots may move, but the disk count persists. If all approximant zeros in each compact off-line region eventually disappear, RH follows. This is an open producer, not established here.
Explicit transient quartet example in centered coordinate u: P_N(u)=((u-d_N)^2+g²)((u+d_N)^2+g²), d_N=1/N, g>0. Roots ±d_N±ig converge to ±ig, each double in P_infty=(u²+g²)^2. This proves possible quartet coalescence in a polynomial family, not xi. N is refinement index, not physical time; no measured lifetime inferred. No Lean compilation or RH certificate.


# SU200 — Interdisciplinary spectral transfer criterion
Let F_N be holomorphic approximants converging locally uniformly to xi. Suppose a source discipline supplies operators A_N and a rigorously proved spectral correspondence: every zero of F_N in the critical strip maps to a spectral point lambda with |Re(s)-1/2| <= C_K |Re(lambda)| on each compact K. If the relevant spectral points satisfy |Re(lambda)|<=e_N(K) with e_N(K)->0, Rouche persistence implies every nontrivial zero of xi lies on the critical line. This is a conditional transfer theorem. A sufficient stronger source property is A_N=S_N+E_N with S_N skew-adjoint and ||E_N||->0: for normalized eigenvector v, |Re(lambda)|=|Re <E_N v,v>|<=||E_N||. No normality of A_N needed. A physical damping law alone does not establish this bound or spectral correspondence. Candidate source domains: Hamiltonian dynamics, orbital control, quantum resonances, acoustics, electromagnetic transmission, numerical spectral approximation. Formation, transition and stabilization are research stages, not established universal physical laws. Missing: construct arithmetic F_N, A_N and correspondence independently, and prove vanishing defect. No Lean certification or RH closure.


## Editorial closure SU192–SU200
[Article 05 — Transient Quartet Spectral Bridge](../Papers/05-TransientQuartetSpectralBridge.md). Conditional theorem complete in text; arithmetic producer open; FINAL_ROOT 0/1.


# SU201 — Arithmetic companion operator and MCNF semantic interface
Let F(w)=xi(1/2+sqrt(w))=sum a_k w^k, entire by evenness, and Q_N(u)=sum_{k=0}^N a_k u^(2k). Q_N converges locally uniformly to xi(1/2+u). For a_N !=0, normalize Q_N to monic degree d=2N with coefficients c_j. On C^d define companion C_N e_j=e_{j+1} for j<d-1 and C_N e_{d-1}=-sum c_j e_j (indices 0..d-1). Its characteristic polynomial is Q_N/a_N. This constructs an arithmetic operator independently of RH, with exact zero/eigenvalue correspondence.
Define S_N=(C_N-C_N*)/2, E_N=(C_N+C_N*)/2. S_N skew-adjoint, E_N self-adjoint, |Re lambda|<=||E_N||. However for N>=2, <E_N e_0,e_1>=1/2 (C_N e_1=e_2), so ||E_N||>=1/2. The canonical Euclidean companion cannot satisfy the vanishing-defect sufficient criterion. Similarity changes the norm and may be investigated, but no successful metric is established.
Alternative local criterion: for each compact K, sup of |Re lambda| over eigenvalues in K tends to zero (empty supremum defined as zero for nonnegative values). By Rouche this implies RH; conversely RH implies it by compactness and local uniform convergence. It is an equivalent obligation, not a proof.
MCNF typed interface: exact values in C; admissible families subsets of C; approximate zero family {u: |Q_N(u)|<=epsilon}; exact zero fiber epsilon=0; refinement by intersection; transport by image; correlated operations via joint admissible sets, not independent Cartesian products unless independence is justified. Empty set represents incompatibility; unknown information is a separate tag, not empty. Undefined operations use partial maps (Option); NaN, NULL and None remain tagged semantic states, not field elements. Proof holes are proof status, not numbers. Hyperreal standard part is a partial map on finite elements in a separately specified nonstandard extension. Laws: intersection associative/commutative/idempotent; image preserves unions and is monotone; image of intersection is contained in intersection of images; exact fibers nested in approximate fibers. For nonnegative epsilon tending to zero, intersection of all residual fibers equals exact fiber for a fixed function. Changing functions requires uniform convergence and compactness. Quartet reflection preserves Q_N zero set since Q_N even with real coefficients.
This establishes a concrete arithmetic operator and a no-go bound for its naive metric. Universal exclusion, independent vanishing defect and Lean verification remain open. No claim that semantic tags form a field or that physical analogies prove RH.


# SU202 — Historical Horizon Prime operator recovery
Source: https://github.com/ShantiDraconis/Horizon_Prime_-framework/blob/076fa74a2eb819a17e11beb68350d4c6a679be31/horizon_prime/spectral.py
Verbatim archive: Formalization/Riemann/Recovered/Archive/HorizonPrimeSpectral.py.txt (07436dc).
Actual implementation H(t)=D+t A, D=diag(gamma_j), A_mn=1/(gamma_m-gamma_n) for m!=n, zero diagonal, distinct real gamma. A*=-A. Thus ||H-H*||_F=2|t| ||A||_F and ||H||_F²=||D||_F²+t²||A||_F² by orthogonality. Normalized defect is 2|t| ||A||_F/sqrt(||D||_F²+t²||A||_F²), increasing for positive t when both norms nonzero, with range [0,2), not [0,1] as docstring claims. For iH, Hermitian part i t A has norm |t| ||A||, giving |Re lambda(iH)|<=|t| ||A||. The top-level docstring incorrectly calls diag(1/2+i gamma) Hermitian; the implemented real diagonal is correct. The operator takes known zero heights as inputs and t as a free parameter, not an arithmetic producer of all xi zeros. No proof of t->0 or determinant correspondence with xi. Exact creation date not established from retrieved snapshot. No Lean compilation.


# SU203 — Weighted metric spectral bridge and terminal obligations
For arithmetic companion C_N, let G_N be positive definite Hermitian. If -2e_N G_N <= C_N* G_N+G_N C_N <= 2e_N G_N in Loewner order, then for any eigenvector v with eigenvalue lambda, evaluation on v gives |Re lambda|<=e_N. Proof uses v*G_N v>0. Conversely for any finite matrix and e strictly larger than max |Re lambda|, Jordan similarity and diagonal scaling make nilpotent superdiagonal entries arbitrarily small; the transformed Hermitian part has norm <=e. Pulling back the Euclidean metric yields G. Thus existence of such metrics with vanishing e_N is not an independent proof of spectral concentration. Global metric bound is stronger than the local compact criterion of SU200; roots escaping to infinity may obstruct it. A local invariant spectral subspace version suffices but must be constructed without assuming RH.
Remaining: (1) arithmetic metric or alternative local invariant subspace producer; (2) independent vanishing defect bound; (3) local uniform convergence and Rouche transport formalization; (4) typed MCNF operations and laws Lean integration; (5) kernel axiom audit and terminal theorem without RH premises. Historical Horizon Prime model supplies a comparison law, not the metric producer. No new deployment or Lean certification.


# SU204 — Quantitative gain and constructive total nonnegativity
Preserve historical counterexamples ganho_estrito_nao_basta and psd_nao_tn; they are valid, not defective proofs.
## Gain upgrade
If D_n>=0 and D_(n+1)<=(1-alpha_n)D_n with 0<=alpha_n<=1, induction gives D_N<=D_0 product_(n<N)(1-alpha_n)<=D_0 exp(-sum_(n<N)alpha_n), using 1-x<=exp(-x). Divergence of the gain sum implies D_N->0. For alpha_n=1/(n+2), telescoping gives D_N<=D_0/(N+1). Application to actual Baez-Duarte residual requires independent proof of the gain bound; no such proof here.
## TN upgrade
Square upper or lower bidiagonal matrices with nonnegative entries are totally nonnegative: every nonzero minor term has order-preserving matching, so its determinant is nonnegative. Cauchy-Binet preserves TN under finite products. Entrywise convergence preserves every fixed finite minor by polynomial continuity. In growing dimensions require each fixed minor eventually defined. Thus products of nonnegative bidiagonal factors converging entrywise to Toeplitz(aXi) imply RH by historical ATK.ProdTN.rh_de_aproximacoes_tn. In particular finite lower Toeplitz factors I+c S, c>=0, with S the lower shift, encode positive linear factors. The independent coefficient approximation remains open; historical rh_iff_fatores_positivos identifies its equivalence to RH.
## Status
Generic strengthened lemmas proved in text. Historical source unchanged to preserve valid counterexamples. Neither arithmetic gain nor TN producer established. No Lean compilation. FINAL_ROOT 0/1.


# SU205 — Exact arithmetic gain and positive factor terminal reduction
For nested finite-dimensional Baez-Duarte spaces V_N, let r_N=chi-P_VN chi and v_N=(I-P_VN)rho_next. If v_N=0, D_(N+1)=D_N. Otherwise orthogonal decomposition gives D_(N+1)=D_N-|<r_N,v_N>|²/||v_N||². For D_N>0 define alpha_N as the subtracted term divided by D_N, zero for redundant directions. Cauchy-Schwarz gives 0<=alpha_N<=1. Thus the multiplicative gain law is exact, not an assumption. If D_0>0, D_N->0 iff some alpha_N=1 or sum alpha_N diverges (assuming no unit gain for the latter): if sum finite then eventually alpha<=1/2 and -log(1-alpha)<=2alpha, so product positive. Actual divergence remains open and equivalent to RH via Baez-Duarte.
Route B: set b_k=a_k/a_0. For nonnegative factor parameters c_Nj, elementary symmetric coefficients e_k converge to b_k iff the associated positive factor products converge coefficientwise. Necessary first two moment constraints: sum c_Nj -> b_1 and sum c_Nj² -> b_1²-2b_2. More generally Newton identities determine every fixed power sum in the limit. Positive factor construction requires all orders, not only these constraints. Existing ATK.ProdTN.rh_iff_fatores_positivos supplies the terminal equivalence. No independent producer established.
G01 exact projection geometry available; alternative companion metric producer open. G02 gain law established, divergence open. G03 classical transport available in text, integration pending. G04 semantic interface partial. G05 no new kernel run. FINAL_ROOT 0/1. No claim of RH resolution.


# SU206 — Joint residual and moment attack
Let D_N be the Baez-Duarte squared residual, and m_k the signed logarithmic Taylor coefficients of F'/F. Define H_r^(k)=(m_(i+j+k)). For each finite real vector x, define q=x^T H x. A negative q is a finite obstruction to the Stieltjes moment criterion, hence implies not RH by the historical moment equivalence. Independently D_N decreases to D_inf, and RH iff D_inf=0. Consequently q<0 implies D_inf>0, but this implication through RH provides no explicit numerical lower bound.
A genuinely quantitative joint producer would establish for every fixed r,k,x an inequality q >= -C_(r,k,x) D_N - eta_N with eta_N->0; alone this only transfers residual convergence to moment positivity, so does not close either route. A stronger useful target is a reverse estimate D_inf <= C_j E_j where E_j is an independently vanishing arithmetic error, or an explicit gain lower bound derived from independently certified moment data. Do not assume either.
Exact joint obstruction functional J_N=D_N+sum_(j<=N) 2^(-j) min(1,max(0,-q_j)), where q_j enumerates all rational-vector Hankel tests including shifts 0,1. The sum increases, D_N decreases; J_N need not decrease. J_N->0 iff RH, using density of rational vectors and historical Stieltjes criterion. This combines both diagnostics without cancellation, but is not a new proof. If any q_j<0, J_N>=2^(-j)min(1,-q_j) for N>=j. Under RH all penalties vanish and J_N=D_N. For independent attack prioritize explicit cross estimates between arithmetic projection residual and logarithmic moments, rather than combining equivalent hypotheses. No such estimate or Lean certification established. FINAL_ROOT 0/1.


# SU208 — Exact integral decomposition and arithmetic cell bounds
For rho_k(t)={1/(kt)}, chi=1_(0,1], E_N(c)=integral_0^infty |chi-sum c_k rho_k|² dt. Split at 1: tail equals B², B=sum c_k/k. Substitute x=1/t on (0,1]: E=B²+integral_1^infty (1-sum c_k {x/k})² dx/x². On [m,m+1) all floors floor(x/k)=floor(m/k), hence residual A_m-Bx with A_m=1+sum c_k floor(m/k). Exact cell integral I_m=A_m²/[m(m+1)]-2 A_m B log(1+1/m)+B². For integer M>=1, E=B²+sum_(m=1)^(M-1) I_m+R_M, 0<=R_M<= (1+sum |c_k|)²/M. This is an unconditional two-sided computable enclosure for any finite c. If B=0, E=sum_(m>=1) A_m²/[m(m+1)]. For fixed N,c tail tends to zero; for varying c_N choose M_N sufficiently large relative to (1+||c_N||_1)². This controls quadrature error, not the residual itself. RH requires a sequence c_N for which B_N²+finite cell sum tends to zero, not established. No Lean run. FINAL_ROOT 0/1.


# SU209 — Exact Mobius cell cancellation and balanced correction
Let c_k=-mu(k), 1<=k<=N. The divisor identity sum_(k<=m) mu(k) floor(m/k)=1 gives A_m=0 for 1<=m<=N. Write S_N=sum_(k<=N) mu(k)/k. Then B=-S_N and the exact energy contribution from x in [1,N+1) plus t>1 is (N+1) S_N². This is not known to tend to zero.
A balanced correction is to add coefficient c_(N+1)=(N+1)S_N. It makes B=0 exactly and leaves A_m=0 for m<=N. Therefore E_(N+1)=sum_(m>=N+1) A_m²/[m(m+1)], with A_m=1-sum_(k<=N) mu(k) floor(m/k)+(N+1)S_N floor(m/(N+1)). The generic tail bound is (1+N+(N+1)|S_N|)²/(N+1), which does not vanish. This construction proves exact cancellation of all initial cells and exterior tail t>1, but not weighted infinite arithmetic tail convergence. No claim of RH proof. No Lean run. FINAL_ROOT 0/1.


# SU211 — Exact MCNF coefficient recovery and remaining limit
Let T_N:R^N->H map coefficients to sum c_k rho_k. G=T* T and b=T* chi. ker G=ker T since c^T G c=||Tc||². For z in ker G, z^T b=<Tz,chi>=0, so b lies in range G. Thus c*=G^dagger b solves Gc=b; all minimizers are c*+ker G, with unique minimum Euclidean norm representative c*. E(c)=D_N+||T(c-c*)||² and D_N=1-b^T G^dagger b. These identities close finite coefficient recovery even for singular Gram matrices. For nested V_N, projections converge strongly to projection onto V=closure(union V_N): for M>=N, ||P_M chi-P_N chi||²=D_N-D_M, so Cauchy; limit belongs to V and residual is orthogonal to each V_N, hence V. Therefore D_inf=||chi-P_V chi||². The missing assertion chi in V is precisely BD/RH. MCNF tags cannot imply membership. No independent vanishing bound or Lean run. FINAL_ROOT 0/1.


# SU212 — Exact G02 gain series and obstruction
Let v_n=(I-P_(n-1))rho_n. Define g_n=|<chi,v_n>|²/||v_n||² when v_n!=0, else 0. Orthogonal projection yields D_N=1-sum_(n<=N)g_n and D_inf=1-sum_(n>=1)g_n. For block Gram G_n=[[G_(n-1),u],[u^T,a]], b_n=(b,b_new), let s=a-u^T G_(n-1)^dagger u and h=b_new-u^T G_(n-1)^dagger b. Then s=||v_n||², h=<chi,v_n>, g_n=h²/s if s>0, else 0 (h=0). This is an exact arithmetic scalar recurrence including singular cases. Bessel gives sum g<=1; equality requires completeness for chi, equivalent to RH. Tail identity D_N=D_inf+sum_(n>N)g_n shows that bounding the gain-series tail from above does not bound D_inf from above except by D_N. A sufficient independent block bound is sum_(n=N+1)^M g_n>=q D_N for fixed q>0 and some M>N for every N with D_N>0; iteration yields D_inf=0. No such arithmetic bound established. No Lean run. FINAL_ROOT 0/1.
