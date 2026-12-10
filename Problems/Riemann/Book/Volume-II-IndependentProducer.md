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
# SU174–SU180 — Terminal chain and exact remaining obligation
Tiago Fagliari — Shanti Draconis

SU174. F(w)=xi(1/2+sqrt(w)) is entire of order 1/2 and F(0)>0. Its genus-zero product over zeros lambda counted with multiplicity gives F'/F=sum 1/(w-lambda). The sum of reciprocal absolute zeros converges. Set x_lambda=-1/(4 lambda). SU172 implies |x_lambda|<1. Expansion near zero gives b_j=4 sum x_lambda^(j+1), hence h_jk=4 sum x_lambda^(j+1)(1-x_lambda)^k. Absolute convergence for each fixed j,k follows from summability of |x_lambda|. Conjugation makes these sums real, not necessarily nonnegative.

SU175. Exact obstruction to the universal inequalities: if h_jk>=0 for every j,k, Hausdorff gives a finite positive measure on [0,1] with moments b_j. Its transform G(z)=int (1-zx)^(-1) dmu is analytic on C\[1,infinity). Locally G=F'(-z/4)/F(-z/4). Meromorphic uniqueness excludes every pole off [1,infinity); logarithmic derivative poles cannot cancel because their residues are nonzero. Thus every lambda is negative real. Conversely under RH the spectral formula supplies positive weights 4 x_lambda and h_jk>=0. This is an exact equivalence, not a proof of positivity.

SU176. Under the universal inequalities, the positive spectral measure has infinite support (infinitely many distinct xi zeros). Andreief yields strict positivity of every shifted Hankel determinant.

SU177. SU155 yields RH from this positivity. SU178. ATK.Reformulacoes.rh_iff_certificados transports RH into the universal coefficient Producer. SU179. ATK terminal_of_producer transports that producer to standard Mathlib RiemannHypothesis. SU180. Audit the unconditional theorem only after an independent proof of h_jk>=0 or another independent producer is supplied. No new Lean compilation performed.

The chain is complete as a conditional argument. The sole substantive premise in this route is universal nonnegativity of the spectral sums SU174. FINAL_ROOT remains 0/1. No finite tests or formal transports establish that premise.
