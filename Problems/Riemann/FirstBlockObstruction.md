# MC-RH-023 — First-block obstruction
Status: proof in text, not Lean-certified. Uses classical existence of a critical-line zeta zero (Hardy's theorem), not RH.

Let I_N={N+1,...,2N+1}, a_N=mean_{m in I_N} M(m), V_N=Σ_{m in I_N}(M(m)-a_N)^2. Claim: V_N is not o(N²).

Suppose otherwise. For K=floor(3N/2), both overlaps I_N∩I_K and I_K∩I_{2N} have cardinality comparable to N. For any overlapping blocks I,J with means a,b, averaging the constant a-b over the overlap and using Cauchy-Schwarz yields |a-b|≤sqrt(V_I/|I∩J|)+sqrt(V_J/|I∩J|). Thus a_{2N}-a_N=o(sqrt N). Along N=2^j, telescoping and summing a geometric series gives a_{2^j}=o(2^{j/2}): split the increments at a fixed index after which each is bounded by epsilon times 2^{j/2}, then let epsilon→0.

Consequently Σ_{m=N+1}^{2N} M(m)^2≤V_N+(N+1)a_N²=o(N²) along dyadic N. Equivalently the integral of M(x)^2 over [N+1,2N+1] is o(N²).

For s=σ+it, F(s)=∫_1^∞ M(x)x^{-s-1}dx converges locally uniformly for σ>1/2 by dyadic Cauchy-Schwarz. For σ>1, partial summation gives F(s)=1/(sζ(s)). The identity theorem gives sζ(s)F(s)=1 throughout σ>1/2 except s=1. In particular there are no zeros in that open half-plane under the supposition.

Fix a critical-line zero s0=1/2+it0. For 0<δ≤1, the absolute integral on the jth dyadic block is bounded by ε_j 2^{-jδ}, with ε_j→0, by the same Cauchy-Schwarz bound uniformly in δ. Hence δ|F(s0+δ)|→0: split off finitely many blocks and bound the remainder by sup_{j≥J} ε_j δ/(1−2^{-δ}), then let J→∞. But the reciprocal 1/(sζ(s)) has a pole at s0 of integer order at least one, so δ|F(s0+δ)| cannot tend to zero. Contradiction.

For any real constant C_N, Σ_{I_N}|M(m)+C_N|²≥V_N. Since weights 1/[m(m+1)] are bounded below by 1/[(2N+1)(2N+2)] on I_N, the first-block energy cannot tend to zero for any such constant correction. In particular the MC-RH-019 raw Mobius prefix with one compensating coefficient fails the MC-RH-020 convergence target. This is an obstruction to that candidate, not to RH or optimal Gram approximation. Distributed corrections or a different coefficient family are required. No novelty claim.
