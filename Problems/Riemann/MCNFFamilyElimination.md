# MCNF family elimination and the Riemann hypothesis

Tiago Fagliari — Shanti Draconis / M-Core

## Historical sources

M-Core commit 43000a9c32f26d8c22da1accce20c53384cecb67, atk-kernel/ATK/MCNFFalta.lean and MCNFParameterRecovery.lean. The former defines typed admissible families, refinement, complete exclusion, strict_cycle and proof evidence. The latter proves parameter recovery and residual lower bounds.

## Conditional elimination theorem

Let E be the nontrivial zeros of the classical zeta function outside the critical line. Set d(s)=(Re(s)-1/2)^2. Assume for every s in E there exists a real q_s<1 with d(s)<=q_s*d(s). Since d(s)>=0, strict_cycle implies d(s)=0, contradicting membership in E. Hence E is empty and RH follows. The converse is vacuous. This is an equivalent criterion, not an independent proof.

## Exact obstruction

The historical strict_cycle theorem requires the contraction inequality as input. Symmetry alone preserves d and cannot establish strict contraction. The historical residual_minimum gives a lower bound w/(1+w) <= x^2+w(1-x)^2 for w>=0, not a vanishing upper bound. Complete exclusion requires both coverage and emptiness. None of these lemmas supplies the missing inequality independently.

## Article status

Conditional composition proved in text. No new Lean kernel verification. Independent RH terminal remains 0/1. Do not promote pending proof evidence to established.
