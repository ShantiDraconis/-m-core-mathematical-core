# G02 BCF producer recovery
Historical sources; not an unconditional proof.

## M-Core@43000a9c32f26d8c22da1accce20c53384cecb67/imports/final-proof/RIEMANN/ad3011f1/research/r2/DNLimitZeroAttack.md
Blob 90c119a3972f87d16545d3f865f78af2fda7511f
```
# R2 — DNLimit = 0 attack

Base: R1 GREEN_EXTERNAL_INTERFACE @ 53d97bc0a3e64de419f4214625ae75a9e1ecb178

Current research head before this analytic consolidation:
fa5b81a72a9ce400193ec8550785f3ab9c261524

Scientific status:
- target: \`concreteNBData.DNLimit concreteGeneratorFamily = 0\`
- \`dnlimit_eq_zero_proved = false\`
- \`rh_proved = false\`
- no Lean theorem is emitted in R2 until an unconditional L2 upper bound is obtained.

## 1. Exact model and normalization

The R0/R1 chain fixes the model:

\[
\chi(x)=1_{(0,1)}(x),\qquad
\rho_a(x)=\left\{\frac1{a x}\right\},\qquad a\in\mathbb N_{>0},
\]

in \(L^2((0,\infty),dx)\).

The internal family is indexed by \(n\in\mathbb N\) with \(a=n+1\).

Define the dilation convention used in this note by

\[
(D_a f)(x)=f(a x).
\]

Then

\[
D_aD_b=D_{ab},\qquad
\|D_a f\|_2^2=\frac1a\|f\|_2^2,\qquad
\rho_a=D_a\rho_1.
\]

This convention is deliberate. It avoids the common normalization error
\(\{a/x\}\) in place of \(\{1/(a x)\}\).

Frozen facts already certified upstream:
- \(\chi\in L^2\) and \(\|\chi\|_2^2=1\);
- every concrete \(\rho_a\in L^2((0,\infty),dx)\);
- the concrete generator family is unconditional.

Do not redefine these objects in R2.

## 2. Target vector entry \(b_a\)

For \(a\ge1\),

\[
b_a=\langle\chi,\rho_a\rangle
=\int_0^1 \left\{\frac1{a x}\right\}\,dx.
\]

Set \(t=1/(a x)\). Then \(dx=-dt/(a t^2)\), hence

\[
b_a
=\frac1a\int_{1/a}^{\infty}\frac{\{t\}}{t^2}\,dt.
\]

On \(1/a\le t<1\), \(\{t\}=t\). Therefore

\[
b_a
=\frac1a\left(
\int_{1/a}^{1}\frac{dt}{t}
+\int_1^\infty\frac{\{t\}}{t^2}\,dt
\right).
\]

Using the classical identity

\[
\int_1^\infty\frac{\{t\}}{t^2}\,dt=1-\gamma,
\]

we obtain

\[
\boxed{
b_a=\frac{\log a+1-\gamma}{a}.
}
\]

For the continuous extension \(b(a)=(\log a+1-\gamma)/a\),

\[
b'(a)=\frac{\gamma-\log a}{a^2},
\qquad
b''(a)=\frac{2\log a-2\gamma-1}{a^3}.
\]

These derivative identities are diagnostic only; the certified generator index is integer.

## 3. Exact Gram entry and the cancellation structure

The Gram entry is

\[
G_{a,b}
=\langle\rho_a,\rho_b\rangle
=\int_0^\infty
\left\{\frac1{a x}\right\}
\left\{\frac1{b x}\right\}\,dx.
\]

With \(t=1/x\),

\[
\boxed{
G_{a,b}
=
\int_0^\infty
\left\{\frac{t}{a}\right\}
\left\{\frac{t}{b}\right\}
\frac{dt}{t^2}.
}
\]

This is the exact \(dx\)-model after an explicit change of variables; no
\(dx/x\) or unproved alternate measure is imported.

For every finite truncation \(0<T<\infty\),

\[
\frac{\{t/a\}\{t/b\}}{t^2}
=
\frac1{ab}
-\frac{\lfloor t/b\rfloor}{a t}
-\frac{\lfloor t/a\rfloor}{b t}
+\frac{\lfloor t/a\rfloor\lfloor t/b\rfloor}{t^2}.
\]

Important firewall: the four terms above are **not** individually integrable
over \((0,\infty)\). The identity may be integrated termwise only on a finite
truncation and the limit taken after cancellation. Writing four separate
improper integrals would manufacture divergent expressions and is forbidden.

Near \(t=0\), both fractional parts equal their arguments and the original
integrand equals \(1/(ab)\), so there is no singularity in the full product.
At infinity the full product is bounded by \(1/t^2\), hence integrable.

Symmetry is immediate:

\[
G_{a,b}=G_{b,a}.
\]

If \(d=\gcd(a,b)\), \(a=dp\), \(b=dq\), then \(t=du\) gives

\[
\boxed{G_{a,b}=\frac1d\,G_{p,q}.}
\]

### Vasyunin/cotangent formula used by the engine

For coprime \(p,q\ge1\), define

\[
V(p,q)
=
\sum_{k=1}^{q-1}
\left\{\frac{k p}{q}\right\}
\cot\left(\frac{\pi k}{q}\right).
\]

The implemented symmetric formula is

\[
\boxed{
G_{p,q}
=
\frac{\log(2\pi)-\gamma}{2}
\left(\frac1p+\frac1q\right)
+
\frac{p-q}{2pq}\log\frac qp
-
\frac{\pi}{2pq}
\bigl(V(q,p)+V(p,q)\bigr).
}
\]

Together with the gcd reduction, this gives every finite Gram entry.

Provenance:
- L. Báez-Duarte, *Harmonic Series Summation Lemma and Vasyunin's Formulas*,
  Zap. Nauchn. Sem. POMI 282 (2001), 20–25; J. Math. Sci. 120 (2004), 1653–1656.
- S. Bettin and B. Conrey, *Period functions and cotangent sums*,
  Algebra & Number Theory 7 (2013), formula (13), provides an independently
  published equivalent symmetric Vasyunin formula.
- The repository independently checks the implementation against a truncated
  direct integral in \`research/r2/validate_vasyunin.py\`.

The analytic formula is therefore treated as external mathematical input with
explicit provenance plus an independent numerical identity check; it is not a
project axiom.

### Exact tail in the original x-variable

For \(X\ge1\), \(x\ge X\) implies \(1/(a x)<1\) and \(1/(b x)<1\). Hence

\[
\rho_a(x)\rho_b(x)=\frac1{abx^2}
\]

and

\[
\boxed{
\int_X^\infty \rho_a(x)\rho_b(x)\,dx
=\frac1{abX}.
}
\]

This is useful for independent quadrature checks, not for replacing the closed
Vasyunin formula in the interval-certified engine.

## 4. Finite optimal projection and exact meaning of DN

The frozen NB layer defines

\[
d_N=\|\chi-P_{V_N}\chi\|_2,
\qquad
DN_N=d_N^2.
\]

This distinction is fixed by
\`lean/MCore/RH/NB/Distance.lean\`; the research engine follows it.

For the first \(N\) generators define

\[
G_N=(G_{jk})_{1\le j,k\le N},
\qquad
b_N=(b_j)_{1\le j\le N}.
\]

When \(G_N\) is invertible, the optimal coefficient vector solves

\[
G_N c_N=b_N.
\]

Since \(\|\chi\|_2^2=1\),

\[
\boxed{
DN_N
=
1-b_N^T G_N^{-1}b_N.
}
\]

Thus the JSON field \`DN\` is the **squared** residual. The residual norm is
\(\sqrt{DN_N}\).

The Arb backend uses ball arithmetic and a rigorous matrix solve; every
successful finite solve encloses the exact finite coefficient vector and
finite \(DN_N\). This certifies only finite \(N\).

## 5. Interval-certified finite ladder

Runtime:
- Python 3.12
- python-flint 0.9.0 / Arb
- mpmath 1.3.0
- numpy 2.3.5
- scipy 1.17.0
- sympy 1.14.0

The dedicated workflow validates:
1. pinned dependency installation;
2. Arb constants and rigorous solve;
3. independent truncated-integral Vasyunin checks;
4. mpmath pilot;
5. Arb interval solve;
6. semantic non-promotion firewall.

Current certified values:

| N | DN_N = d_N^2 | DN_N log N |
|---:|---:|---:|
| 2 | 0.2899645737422027318112005834160466 | 0.2009881267516741735073435060640294 |
| 4 | 0.06512886865990024957106136367286124 | 0.09028778336933768317047902206236882 |
| 8 | 0.02416142158589668502280894301085134 | 0.05024226375175346904235009514896138 |
| 16 | 0.01789402347696943509905506314795876 | 0.04961276768773933359053561513017498 |
| 32 | 0.01405194369952985983642504072212329 | 0.04870032578358104817080025529562167 |
| 64 | 0.01137604029967365814705897002932677 | 0.04731162155793066882276971344724531 |
| 128 | 0.009658549278111909910035392571452577 | 0.04686357340295795809826330378435643 |
| 256 | 0.008233716277261021441598038102635435 | 0.04565741778491204755750270431193501 |

For \(N=256\), the rigorous solve also certifies a positive Gram determinant
around \(5.15549\times10^{-893}\). The finite matrix is therefore invertible.

The \(N=256\) artifact is:
- run 35284617230
- job 105414089528
- artifact 10523628899
- SHA-256 c09854db08a327ee23e19d981fdec61d57d20fee1dcb2fb780be74b74385b106
- Arb decimal precision 140

## 6. Burnol rate guardrail

Burnol's unconditional lower bound is asymptotic:

\[
\liminf_{N\to\infty} DN_N\log N
\ge
\sum_{\Re\rho=1/2}\frac{m(\rho)^2}{|\rho|^2}.
\]

It is **not** a pointwise inequality for every finite \(N\). Consequently the
finite value at \(N=256\) may lie below a proposed limiting constant without
contradicting Burnol.

Under RH plus simplicity, the full zero sum becomes the familiar conjectural
constant

\[
2+\gamma-\log(4\pi)\approx0.0461914179322420.
\]

The data are useful for diagnostics only. They do not establish that
\(DN_N\log N\) converges to that constant, and they do not establish any
uniform upper bound.

## 7. Mellin interface

For \(0<\Re s<1\),

\[
\int_0^\infty \rho_a(x)x^{s-1}\,dx
=
-a^{-s}\frac{\zeta(s)}{s},
\]

with the sign convention following
\(\int_0^\infty\{t\}t^{-s-1}dt=-\zeta(s)/s\).

This explains why the real Hilbert approximation problem detects complex zeta
zeros. R1, however, is the authoritative criterion interface. R2 does not
replace R1 by an informal Mellin argument.

## 8. Exact reduction of the open frontier

For any explicit coefficient vector define

\[
v_N=\sum_{k=1}^N c_{N,k}\rho_k,
\qquad
E_N=\|\chi-v_N\|_2.
\]

Best approximation gives

\[
d_N\le E_N,\qquad DN_N\le E_N^2.
\]

Therefore an unconditional explicit family satisfying

\[
E_N\to0
\]

is sufficient for \`DNLimit = 0\`.

Equivalently, any rigorously proved sequence
\(\varepsilon_N\to0\) with

\[
DN_N\le\varepsilon_N
\]

closes R2.

A bound of the form

\[
DN_N\le\frac{C}{\log N}
\]

would suffice, but the finite ladder does **not** prove such a bound. Producing
any unconditional vanishing upper bound is already the genuine RH-equivalent
mathematics exposed by R1.

## 9. Route audit / falsification

Reject a candidate if it:
- assumes RH or an equivalent statement;
- uses the RH-conditional damped Möbius convergence estimate as an
  unconditional step;
- infers an infinite limit from finitely many Arb-certified N;
- integrates the four floor-expanded Gram terms separately over
  \((0,\infty)\);
- transports a Gram formula from a different measure without an explicit
  isometry/change of variables;
- confuses \`dN\` with \`DN=dN^2\`;
- treats Burnol's liminf as a pointwise lower bound;
- changes \(\rho_a=\{1/(a x)\}\) to \(\{a/x\}\) in the certified dx model.

## 10. Finite Möbius coefficient diagnostics

The interval-certified N=256 run at source
`77be7ec1a7d4e8c834a1afc8dc30cbcf62d61ec1` also tests explicit coefficient
families inside the same exact Gram model.

Squared L2 errors at N=256:

- raw Möbius coefficients \(c_n=-\mu(n)\):
  \(E_N^2=0.0417581690537262214999818766465277896\ldots\);
- square-root logarithmic taper:
  \(E_N^2=0.0436082257713104680853885692999207987\ldots\);
- linear logarithmic taper:
  \(E_N^2=0.1242877077163881918488587124202360152\ldots\).

For comparison, the optimal finite projection has

\[
DN_{256}=0.0082337162772610214415980381026354345\ldots
\]

so none of these explicit families is close enough to substitute for the
optimal coefficients at N=256.

A stronger finite structural signal appears in the optimal vector itself:

- squarefree indices among 1,...,256: 157;
- sign matches between the optimal coefficient and \(-\mu(n)\): 157/157;
- mean absolute optimal coefficient on squarefree indices:
  \(0.3630560816477301\ldots\);
- mean absolute optimal coefficient on nonsquarefree indices:
  \(0.05580093176501322\ldots\).

Classification: `INTERVAL_CERTIFIED_FINITE_N_MODEL_EVIDENCE` for the explicit
candidate errors; coefficient summary statistics are descriptive model
evidence. The 100% finite sign match does **not** imply an all-N sign theorem
or an asymptotic coefficient formula.

The next high-value analytic question is therefore narrower than a blind
search over coefficients: determine whether the optimal vector admits a
provable decomposition

\[
c_{N,n}=-\mu(n)w_N(n)+r_{N,n}
\]

with an explicit weight \(w_N\) and an error term whose Gram energy is
uniformly controlled and tends to zero. Establishing such a statement without
assuming RH would provide a concrete route toward the required upper bound.

## Frontier

OPEN_BRIDGE:

\[
\boxed{
\texttt{concreteNBData.DNLimit concreteGeneratorFamily = 0}
}
\]

No project axiom.
No sorry.
No RH theorem emitted.


## 11. Explicit Riesz–Möbius candidate selected by Arb diagnostics

The dyadic finite-N probe is recorded in
`audit/R2_MOBIUS_DYADIC_PROBE.md`.

It tests the explicit weights

[
w_{N,alpha}(n)
=
left(\frac{log(N/n)}{log N}\right)^alpha
quad (1le nle N),
]

with coefficients

[
c_{N,n}=-mu(n)w_{N,alpha}(n).
]

On the grid (alpha=m/16), finite interval evidence selects the narrow band
([3/16,1/4]). With scale fixed exactly to one, (3/16) is the best tested
exponent at N=64,128,256, while (1/4) is best at N=32. This is not evidence
for a limiting exponent theorem.

Define

[
P_{N,alpha}(s)
=
sum_{nle N}\frac{mu(n)w_{N,alpha}(n)}{n^s}.
]

For

[
v_{N,alpha}
=
-sum_{nle N}mu(n)w_{N,alpha}(n)\rho_n,
]

Mellin–Plancherel yields the exact finite identity

[
\boxed{
|chi-v_{N,alpha}|_2^2
=
\frac1{2pi}int_{mathbb R}
\frac{
|1-zeta(\tfrac12+it)P_{N,alpha}(\tfrac12+it)|^2
}{
\tfrac14+t^2
},dt.
}
]

This converts the selected R2 route into one sharp analytic obligation:

[
existsalpha\text{ explicit},qquad
int_{mathbb R}
\frac{
|1-zeta(\tfrac12+it)P_{N,alpha}(\tfrac12+it)|^2
}{
\tfrac14+t^2
},dt
longrightarrow0.
]

No known unconditional estimate in the audited literature supplies this
limit. A proof of it would itself close the Nyman–Beurling frontier.

The finite data therefore select a concrete family to study, but they do not
reduce the epistemic status of the final bridge:

`UNIFORM_UPPER_BOUND = OPEN_MATH`.


## 12. Bettin–Conrey–Farmer: unconditional decomposition, conditional close

The literature audit now separates a substantially stronger fact from the
finite taper scan. Bettin–Conrey–Farmer use the explicit linear polynomial

[
V_N(s)=sum_{nle N}
left(1-\frac{log n}{log N}\right)\frac{mu(n)}{n^s}.
]

Their Lemma 2 is explicitly unconditional. For (0<Re(s)<1),

[
V_N(s)
=
\frac1{zeta(s)}
left(1-\frac1{log N}\frac{zeta'}{zeta}(s)\right)
+
\frac1{log N}sum_\rho R_N(\rho,s)
+
\frac1{log N}F_s(1/N),
]

with

[
R_N(\rho,s)
=
operatorname{Res}_{z=\rho}
\frac{N^{z-s}}{zeta(z)(z-s)^2}.
]

Therefore

[
1-zeta(s)V_N(s)
=
\frac1{log N}
left[
\frac{zeta'}{zeta}(s)
-zeta(s)sum_\rho R_N(\rho,s)
-zeta(s)F_s(1/N)
\right].
]

Repository classification of this identity:

`PROVED_EXTERNAL_UNCONDITIONAL_IDENTITY`.

BCF's asymptotic evaluation is a different statement: their Theorem 1 assumes
RH plus
(sum_{|Im\rho|le T}|zeta'(\rho)|^{-2}ll T^{3/2-delta}).
Their Lemma 3, which supplies the zero-residue estimate, also uses RH and
simplicity of the zeros. Those steps are therefore
`CIRCULAR_CONDITIONAL_ASYMPTOTIC` for R2 and cannot be imported as a close.

This changes the research frontier. The fractional (alphain[3/16,1/4])
band remains useful only as a pre-asymptotic finite-(N) diagnostic. The
highest-value analytic blocker is now:

[
\boxed{\texttt{ZERO_RESIDUE_SUM_UNCONDITIONAL_CONTROL}}.
]

The detailed source audit is
`audit/R2_BCF_UNCONDITIONAL_DECOMPOSITION.md`.

## 13. Mellin band probe: where the finite fractional error lives

The dedicated run `35291411995` reconstructed approximately 96--97% of the
fixed (alpha=3/16) Gram error by direct Mellin quadrature on
(|t|le500). This is numerical model evidence, not interval-certified
quadrature and not a tail theorem.

For (N=256), the largest recorded contributions are

[
E^2_{|t|<1}approx0.00844086,qquad
E^2_{10<|t|<20}approx0.00429602,qquad
E^2_{20<|t|<50}approx0.00569178.
]

Thus the finite error is distributed across low frequency and the first-zero
region; it is not explained by a single removable high-frequency tail. This
supports shifting effort from further blind finite-(N) scans to the BCF
zero-residue decomposition.

```

## M-Core@43000a9c32f26d8c22da1accce20c53384cecb67/imports/final-proof/RIEMANN/ad3011f1/audit/R2_ZERO_RESIDUE_OBSTRUCTION.md
Blob 54a3cec12164fdae18dfcc619cd173fde7cfa6a4
```
# R2 — zero-residue obstruction audit

Status: **OPEN_MATH boundary audit**.

Repository: `ShantiDraconis/m-core-riemann`  
Branch: `research/r2-dnlimit-zero`

This note explains why the BCF zero-residue term must remain one mathematical
frontier rather than being split into artificial “technical” gates.

## 1. Unconditional BCF identity

For the linear Riesz–Möbius polynomial

[
V_N(s)=sum_{nle N}left(1-\frac{log n}{log N}\right)\frac{mu(n)}{n^s},
]

Bettin–Conrey–Farmer Lemma 2 gives unconditionally

[
1-zeta(s)V_N(s)
=
\frac1{log N}
left[
\frac{zeta'}{zeta}(s)
-zeta(s)sum_\rho R_N(\rho,s)
-zeta(s)F_s(1/N)
\right],
]

where

[
R_N(\rho,s)=
operatorname{Res}_{z=\rho}
\frac{N^{z-s}}{zeta(z)(z-s)^2}.
]

For a simple zero (\rho),

[
R_N(\rho,s)
=
\frac{N^{\rho-s}}
{zeta'(\rho)(\rho-s)^2}.
]

Thus a zero (\rho=sigma+igamma) with (sigma>1/2), evaluated near the
critical line, carries the explicit growth scale

[
|N^{\rho-s}|asymp N^{sigma-1/2}.
]

This does not by itself prove a lower bound because different residue terms can
interfere, but it identifies exactly where an off-critical zero enters the
candidate error.

## 2. Published off-critical-zero stress test

Helmut Maier and Michael Th. Rassias,
*On the Size of an Expression in the Nyman–Beurling–Báez–Duarte Criterion for
the Riemann Hypothesis*, Canadian Mathematical Bulletin 61 (2018), 622–627,
DOI 10.4153/CMB-2017-070-3, analyze the same (V_N).

Under the model assumption that there is exactly one nontrivial off-critical
quadruplet

[
sigma_0pm igamma_0,qquad 1-sigma_0pm igamma_0,
qquad sigma_0>1/2,
]

plus a discrete (1/|zeta'(\rho)|^2) growth hypothesis, their Theorem 1.1
obtains a main scale

[
\frac{N^{2sigma_0-1}}{(log N)^2}
left[
Acos(2gamma_0log N)
+Bsin(2gamma_0log N)
+C
\right]
]

up to a relative error of order
(N^{1/2-sigma_0+\varepsilon}).

Classification here:

[
\texttt{CONDITIONAL_OFF_CRITICAL_OBSTRUCTION_MODEL}.
]

It is not an unconditional theorem about the actual zeta zero set. Its value
for this audit is structural: it confirms that the BCF residue decomposition
does not hide off-critical zeros inside a harmless remainder.

## 3. Consequence for gate architecture

The R2 endpoint is already equivalent to RH through the certified R1
interface. Therefore a bound strong enough to prove

[
|1-zeta V_N|^2_{mathrm{Mellin}}\to0
]

cannot be expected to emerge from a routine estimate that remains agnostic
about off-critical zeros.

The repository must not turn the following into a chain of apparently
independent easy gates:

- bound each residue;
- sum residues;
- remove off-critical contribution;
- conclude vanishing.

The third item already contains the essential RH obstruction.

The correct minimal DAG is therefore still

[
\text{BCF Lemma 2 (external, unconditional)}
longrightarrow
\boxed{\texttt{ZERO_RESIDUE_SUM_UNCONDITIONAL_CONTROL}}
longrightarrow
DNLimit=0.
]

The boxed node is one `OPEN_MATH` gate.

## 4. What counts as genuine progress on this gate

A candidate result reduces the frontier only if it gives an unconditional
estimate that is strong enough in the project Mellin norm and does not assume
any equivalent form of RH. Examples of useful reductions would be:

- an unconditional cancellation theorem for the complete residue sum in the
  weighted (L^2) norm;
- a different explicit Dirichlet polynomial whose error can be bounded to zero
  without assuming RH;
- a new identity that removes the off-critical residue contribution for a
  demonstrably non-circular reason.

The following do **not** reduce the gate:

- bounds conditional on RH;
- simplicity of all zeros plus RH-dependent estimates;
- the BCF (sum 1/|zeta'(\rho)|^2) hypothesis used together with RH;
- finite zero verification;
- finite-(N) Arb or Mellin numerics;
- splitting the residue sum into more files without a new unconditional
  estimate.

## 5. Current classification

`BCF_LEMMA2 = PROVED_EXTERNAL_UNCONDITIONAL_IDENTITY`

`OFF_CRITICAL_RESIDUE_OBSTRUCTION = STRUCTURALLY_EXPLICIT`

`MAIER_RASSIAS_STRESS_TEST = CONDITIONAL_OFF_CRITICAL_OBSTRUCTION_MODEL`

`ZERO_RESIDUE_SUM_UNCONDITIONAL_CONTROL = OPEN_MATH`

`DNLimit_EQ_ZERO = false`

`RH_PROVED = false`


## 6. Backward-dense unconditional estimate sweep

This section tests the standard unconditional estimate families directly against
the one material gate. The result is deliberately conservative:

NO_SURFACED_UNCONDITIONAL_CLOSING_ESTIMATE_IN_TESTED_FAMILIES

This is not a proof that no such estimate can exist. It is an audit result:
the tested classical families do not match the hypothesis/conclusion/quantifier
profile needed to close the complete BCF residue contribution.

### 6.1 Zero-free region

Modern Vinogradov--Korobov type zero-free regions exclude zeros only in a strip
very close to Re(s)=1. They do not exclude zeros with

1/2 < beta < 1 - eta(|gamma|).

Therefore they leave exactly the possibility that produces the BCF factor

N^(beta-1/2).

Classification:
- HYPOTHESIS_MATCH: PASS
- CONCLUSION_MATCH: FAIL_FOR_CRITICAL_CLOSURE
- QUANTIFIER_MATCH: FAIL_FOR_ALL_NONTRIVIAL_ZEROS
- status: INSUFFICIENT_ZERO_FREE_REGION

Reference audited: Kevin Ford, Zero-free regions for the Riemann zeta
function, 2019, arXiv:1910.08205.

### 6.2 Zero-density estimates

A zero-density theorem controls N(sigma,T), the number of zeros with
beta >= sigma up to height T. Guth--Maynard prove unconditionally an estimate
of the form

N(sigma,T) <= T^(30(1-sigma)/13+o(1)).

This is a strong counting theorem, but it is still compatible with finitely
many off-critical zeros. One such zero is enough to leave a term at the raw
scale N^(beta-1/2). Moreover, zero-density counts zeros; the BCF residue also
depends on local Laurent data such as 1/zeta'(rho) for simple zeros.

Classification:
- HYPOTHESIS_MATCH: PASS
- CONCLUSION_MATCH: FAIL_FOR_WEIGHTED_RESIDUE_VANISHING
- QUANTIFIER_MATCH: FAIL__COUNTING_AVERAGE_DOES_NOT_EXCLUDE_SINGLE_OFF_LINE_ZERO
- status: INSUFFICIENT_ZERO_DENSITY

Reference audited: Larry Guth and James Maynard, New large value estimates for
Dirichlet polynomials, 2024, arXiv:2405.20552.

### 6.3 Positive proportion of simple critical-line zeros

Current unconditional work proves that a large positive proportion of
non-trivial zeros are simple and on the critical line. This is genuine progress
on the zero set, but the R2 gate is universal: even a single remaining
off-critical zero can contribute the N^(beta-1/2) scale.

Classification:
- HYPOTHESIS_MATCH: PASS
- CONCLUSION_MATCH: FAIL_FOR_ALL_ZEROS
- QUANTIFIER_MATCH: FAIL__POSITIVE_PROPORTION_VS_UNIVERSAL_CONTROL
- status: INSUFFICIENT_CRITICAL_LINE_PROPORTION

Reference audited: Levent Alpoge and Ralph Furman, More than two thirds of the
zeta zeros are simple and on the critical line, 2026, arXiv:2608.13637.

### 6.4 Termwise absolute-value estimate

For a simple zero,

|R_N(rho,s)| =
N^(beta-Re(s)) / (|zeta'(rho)| |rho-s|^2).

Taking absolute values destroys any possible cancellation and immediately
requires reciprocal derivative control. On the critical line this leads to
negative moments of zeta'(rho); off the line it also retains the factor
N^(beta-1/2).

BCF explicitly note that convergence issues involving sums of 1/zeta'(rho)
force them to assume their derivative-moment condition in the conditional
closing theorem.

Classification:
- HYPOTHESIS_MATCH: FAIL_WITHOUT_NEW_RECIPROCAL_DERIVATIVE_INPUT
- CONCLUSION_MATCH: POTENTIALLY_STRONG_IF_HYPOTHESIS_WERE_AVAILABLE
- status: BLOCKED_NEGATIVE_ZETA_DERIVATIVE_MOMENT

### 6.5 Cauchy--Schwarz

A natural attempt factors the complete residue sum into a negative
zeta-derivative moment and a weighted zero-location sum. This does not eliminate
the obstruction. The first factor is exactly the type of input used by BCF,
while the second still sees off-critical exponents beta>1/2.

Recent negative-moment results found in the audit are themselves conditional on
RH and/or simplicity in the strength relevant here; they cannot be imported as
unconditional closing evidence.

Classification:
- HYPOTHESIS_MATCH: FAIL__REINTRODUCES_BCF_NEGATIVE_DERIVATIVE_MOMENT
- status: CIRCULAR_OR_UNAVAILABLE_CAUCHY_SCHWARZ_ROUTE

### 6.6 Functional-equation pairing

The functional equation pairs an off-critical zero rho=beta+i gamma with
1-rho and with conjugates. At Re(s)=1/2, their raw N-weights are respectively

N^(beta-1/2) and N^(1/2-beta).

These are reciprocal scales, not equal scales. Symmetry of the zero set alone
therefore does not provide a uniform cancellation identity for the BCF residue
sum. Any cancellation theorem strong enough to remove the growing component
would be new mathematical input and must be stated explicitly.

Classification:
- HYPOTHESIS_MATCH: PASS_FOR_ZERO_SYMMETRY
- CONCLUSION_MATCH: FAIL__NO_UNCONDITIONAL_CANCELLATION_IDENTITY
- status: SYMMETRY_ONLY_NOT_CONTROL

### 6.7 Multiple zeros

The convenient formula

R_N(rho,s)=N^(rho-s)/(zeta'(rho)(rho-s)^2)

is valid only for simple zeros. If rho has multiplicity m>1, then 1/zeta(z)
has a pole of order m, and the residue contains derivatives of N^(z-s), hence
powers of log N, together with higher Laurent coefficients of 1/zeta.

Therefore an unconditional argument cannot silently assume simplicity merely to
make the residue sum termwise manageable.

Classification:
- SIMPLE_ZERO_FORMULA: CONDITIONAL_ON_SIMPLICITY
- MULTIPLE_ZERO_CASE: REQUIRES_HIGHER_ORDER_RESIDUE_CONTROL
- status: MULTIPLICITY_NOT_ELIMINATED

### 6.8 Finite verification

Checking all zeros up to any finite height T0 cannot prove the N->infinity
residue estimate, because unverified zeros above T0 remain in the complete BCF
sum.

Classification:
- CONCLUSION_MATCH: FAIL_FOR_INFINITE_ZERO_SUM
- QUANTIFIER_MATCH: FAIL__FINITE_HEIGHT_VS_ALL_ZEROS
- status: FINITE_VERIFICATION_NOT_CLOSING

## 7. Dense residue conclusion

The sweep leaves the compressed DAG unchanged:

BCF Lemma 2
  -> ZERO_RESIDUE_SUM_UNCONDITIONAL_CONTROL
  -> DNLimit=0.

What survived:
- BCF_LEMMA2 = PROVED_EXTERNAL_UNCONDITIONAL_IDENTITY
- zero-free regions = valid but insufficient
- zero-density estimates = valid but insufficient
- positive-proportion critical-line/simple-zero results = valid but insufficient
- termwise absolute value / Cauchy--Schwarz = blocked by reciprocal
  zeta'(rho) moments and off-critical growth
- functional-equation symmetry = no closing cancellation theorem
- multiple-zero case remains part of the same material obligation
- finite verification cannot change the asymptotic quantifier

Therefore:

ZERO_RESIDUE_SUM_UNCONDITIONAL_CONTROL = OPEN_MATH

MATERIAL_GATE_COUNT = 1

DNLimit_EQ_ZERO = false

RH_PROVED = false

```

## open-math-scoped-final@e0f15e7520f6716188d9c089795bbf0018a0140c/RIEMANN/Riemann/claims/Claim5_UnconditionalVUB.lean
Blob ea765a534cdc04eda2f2b570749dac0c84e2f52a
```
import Riemann.full.Obligations

namespace Riemann.claims

open MCore.RH.NB

def CLAIM_5_ID : String := "UNCONDITIONAL_VANISHING_PRODUCER"
def CLAIM_5_STATE : String := "OPEN_MATH"

/-- This is the exact producer interface. It is intentionally not inhabited here. -/
def Claim5Requirement := Riemann.full.VanishingProducer

end Riemann.claims

```

## m-core-riemann@frozen/rh-explicit-coefficient-producer-green-c994a84d/lean/MCore/RH/NB/ExplicitCoefficientProducer.lean
Blob ec21e183f3e1205b0cd040a171e0cb82220553fa
```
import MCore.RH.NB.ZeroLimitFrontier
import MCore.RH.R0.RhoConcrete

open scoped BigOperators

namespace MCore.RH.NB
namespace NBHilbertData

variable (D : NBHilbertData)

/--
The finite linear combination determined by an explicit coefficient table.
At stage `N`, only the first `N` generators occur.
-/
noncomputable def finiteCoefficientApproximant
    (rho : D.GeneratorFamily)
    (c : ℕ → ℕ → ℝ)
    (N : ℕ) : D.H :=
  ∑ n : Fin N, (c N n) • rho n

/--
Every explicit finite coefficient approximant belongs to the canonical
finite span `V_N`.
-/
theorem finiteCoefficientApproximant_mem_V
    (rho : D.GeneratorFamily)
    (c : ℕ → ℕ → ℝ)
    (N : ℕ) :
    D.finiteCoefficientApproximant rho c N ∈ D.V rho N := by
  classical
  unfold finiteCoefficientApproximant
  exact (D.V rho N).sum_mem (fun n _ =>
    (D.V rho N).smul_mem (c N n) (D.generator_mem_V rho N n))

/--
A single explicit coefficient family whose L2 error tends to zero is a
genuine producer for the finite-span density frontier.
-/
theorem finiteSpanApproximatesChi_of_coefficient_error_tendsto_zero
    (rho : D.GeneratorFamily)
    (c : ℕ → ℕ → ℝ)
    (hzero :
      Filter.Tendsto
        (fun N => ‖D.chi - D.finiteCoefficientApproximant rho c N‖)
        Filter.atTop
        (nhds 0)) :
    D.FiniteSpanApproximatesChi rho := by
  intro ε hε
  have hevent :
      ∀ᶠ N in Filter.atTop,
        ‖D.chi - D.finiteCoefficientApproximant rho c N‖ < ε :=
    (tendsto_order.1 hzero).2 ε hε
  rcases Filter.eventually_atTop.1 hevent with ⟨N0, hN0⟩
  refine ⟨N0, ⟨D.finiteCoefficientApproximant rho c N0,
    D.finiteCoefficientApproximant_mem_V rho c N0⟩, ?_⟩
  simpa using hN0 N0 (le_rfl)

/--
The same explicit L2 convergence closes the canonical `DNLimit = 0`
frontier through the already-certified finite-span equivalence.
-/
theorem DNLimit_eq_zero_of_coefficient_error_tendsto_zero
    (rho : D.GeneratorFamily)
    (c : ℕ → ℕ → ℝ)
    (hzero :
      Filter.Tendsto
        (fun N => ‖D.chi - D.finiteCoefficientApproximant rho c N‖)
        Filter.atTop
        (nhds 0)) :
    D.DNLimit rho = 0 :=
  D.DNLimit_eq_zero_of_finiteSpanApproximatesChi rho
    (D.finiteSpanApproximatesChi_of_coefficient_error_tendsto_zero rho c hzero)

end NBHilbertData
end MCore.RH.NB

namespace MCore.RH.R0

open MCore.RH.NB

/--
Concrete terminal adapter: an explicit coefficient family on the certified
Báez-Duarte generators closes the concrete DN limit as soon as its L2 error
is proved to tend to zero.
-/
theorem concreteDNLimit_eq_zero_of_coefficient_error_tendsto_zero
    (c : ℕ → ℕ → ℝ)
    (hzero :
      Filter.Tendsto
        (fun N =>
          ‖concreteNBData.chi -
            concreteNBData.finiteCoefficientApproximant
              concreteGeneratorFamily c N‖)
        Filter.atTop
        (nhds 0)) :
    concreteNBData.DNLimit concreteGeneratorFamily = 0 :=
  concreteNBData.DNLimit_eq_zero_of_coefficient_error_tendsto_zero
    concreteGeneratorFamily c hzero

end MCore.RH.R0

```