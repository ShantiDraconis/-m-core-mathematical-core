# Beal — mathematical core

For positive integers a,b,c and x,y,z>2, assume a^x+b^y=c^z and gcd(a,b,c)=1. Any prime dividing two bases divides the third by the equation, so the bases are pairwise coprime. Every exponent n>2 has a divisor d equal to 4 or an odd prime: if n has no odd prime divisor it is a power of 2 at least 4. Replace each base a by a^(n/d); coprimality is preserved. Thus only reduced signatures need exclusion.

## Local arithmetic
Put A=a^x, B=b^y, C=A+B. For E: Y²=X(X-A)(X+B), the root differences give Δ=16 A² B² C² and c4=16(A²+AB+B²). For any odd prime l dividing Δ, exactly one of A,B,C is divisible by l. Modulo l the c4 kernel is respectively B², A², or A², all nonzero. Thus v_l(c4)=0 and the displayed integral model is minimal at l (a nonminimal integral model would have c4 valuation at least 4). Its reduction is nodal: exactly two roots coincide, and the third differs. Consequently it has multiplicative reduction at l, with conductor exponent 1 by the standard local elliptic-curve reduction theorem. Its minimal discriminant valuation is 2e v_l(base), where e is the exponent of the unique divisible base. For an odd prime p, p divides this valuation iff p divides e or v_l(base). In particular for distinct primes p,q, p divides 2qv iff p divides v. This arithmetic criterion alone does not establish level lowering or irreducibility.

At 2, if 16 divides A and B≡1 mod 4, put d=(B-A-1)/4 and e=AB/16. Substituting X=4u, Y=8v+4u and dividing by 64 gives v²+uv=u³+du²-eu. This is an integral model under the stated hypotheses, not a universal 2-adic conductor calculation.

## Terminal frontier
Equal reduced exponents are excluded by FLT. The five mixed families are (4,4,p), (4,p,p), (4,p,q), (p,p,q), (p,q,r), with all placements included and distinct letters distinct primes. The historical residual cut reduces to the last three only under additional quartic and signed-power exclusion hypotheses. T55–T57 accept elimination certificates as inputs; they do not construct them. The terminal implication FinalMixedExclusion → BealConjecture is not a proof of its antecedent.

## Sources and status
- [T60.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/T60.lean)
- [T59.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/T59.lean)
- [T55.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/T55.lean)
- [T56.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/T56.lean)
- [T57.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/T57.lean)
- [OpenMath/BealQ10FinalRoot.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10FinalRoot.lean)
- [OpenMath/BealQ10ResidualTerminal.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10ResidualTerminal.lean)
- [OpenMath/BealQ10FreyLevelArithmetic.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10FreyLevelArithmetic.lean)
- [OpenMath/BealQ10FreyIntegralModel.lean](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10FreyIntegralModel.lean)

Paper derivation of odd-prime minimality and conductor uses standard elliptic-curve theory; no new Lean build. Remaining: 2-adic cases, representation irreducibility, valid level lowering and uniform elimination. Beal remains open.

## 2-adic local reduction: integral normalization branch
Assume A is even, B odd, 16|A and B≡1 mod 4 (signed root permutations may be used only with their hypotheses checked). The normalized model above has c4'=(1+4d)^2+48e, odd, and Δ'=e²((1+4d)^2+64e). The factor in parentheses is odd, so v₂(Δ')=2v₂(e)=2v₂(A)-8. Hence this model is minimal at 2. If v₂(A)=4, it has good reduction and conductor exponent 0; if v₂(A)>4, it has multiplicative reduction and conductor exponent 1. This follows from the standard minimal-model reduction criterion. The unnormalized model has v₂(c4)=4. Cases v₂(A)=3 and normalization hypotheses not met are not covered by this argument. No universal conductor or modular exclusion is inferred.

Recovered source: [FreyNormalizedInvariants](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10FreyNormalizedInvariants.lean), [FreyTwoAdic](https://github.com/ShantiDraconis/m-core-beal/blob/541c4e5fcd926fb1245acffb8b4a499bd89e2ee7/lean/MCore/OpenMath/BealQ10FreyTwoAdic.lean). Paper proof, not newly compiled.
