# M-Core — The Riemann Hypothesis
## Arithmetic, Spectral, Geometric and Logarithmic Structures: Towards an Independent Formal Proof
Tiago Fagliari — Shanti Draconis

Research edition; FINAL_ROOT 0/1.

## Parts
1. MCNF foundations and family elimination.
2. CEZ, toroidal geometry and quartet discriminants.
3. Baez–Duarte residual energy and Gram projections.
4. [Interval moments](../Papers/01-IntervalMoments.md).
5. [Logarithmic Hankel](../Papers/02-LogarithmicHankel.md).
6. [Independent producers](../Papers/03-IndependentProducer.md).
7. [FINAL_ROOT](../Papers/04-FinalRoot.md).

[Unified research article](../UnifiedResearchArticle.md).

## Universal frontier
For logarithmic moments m_n, define D_r^(k)=det(m_(i+j+k)) for 0<=i,j<r and D_0^(k)=1. If D_r^(k)>0 for all r,k then both Stieltjes Hankel families are positive definite. Desnanot–Jacobi gives D_(r+1)^(k) D_(r-1)^(k+2)=D_r^(k)D_r^(k+2)-(D_r^(k+1))². A uniform strict inequality on the right is sufficient, not established. Finite positivity is insufficient. Historical interval claims require independently reproducible implementation and audit; do not promote to kernel-certified results. No unconditional RH proof is asserted.

## Final deliverable specification
The book itself is the FINAL_ROOT — 1/1 deliverable, not a separate fourth paper plus a book. Papers I–III are independent research chapters; 04-FinalRoot.md is an interim dependency record to be absorbed into the book's final proof chapter. The final volume must compile all relevant definitions, proofs, numerical certificates, Lean sources, dependency audits and historical provenance into one coherent work. Current research edition remains 0/1 until the unconditional theorem is proved and audited. The 1/1 designation is a target, not a current result.

## Superseding four-volume architecture
- [Volume-I-UniversalPositivity.md](Volume-I-UniversalPositivity.md)
- [Volume-II-IndependentProducer.md](Volume-II-IndependentProducer.md)
- [Volume-III-LeanTerminalAudit.md](Volume-III-LeanTerminalAudit.md)
- [FINAL_ROOT](FINAL_ROOT.md): compilation of all three volumes. Current 0/1, target 1/1.
