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
