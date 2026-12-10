# Interval Certification of Riemann Xi Moments and Finite Hankel Margins

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

Define M_n=integral_0^infty t^(2n) Phi(t) dt with Phi(t)=sum_{k>=1} pi k²(2 pi k² exp(4t)-3) exp(5t-pi k² exp(4t)). Each summand is positive. Historical jensen.py and grupo3.py provide finite numerical experiments, not interval certificates.

For t>=0, the kth summand is bounded above by 2 pi² k^4 exp(9t-pi k² exp(4t)). For k>K, k²>=k and exp(4t)>=1, so on [0,T] the omitted integral is at most 2 pi² exp(9T) T^(2n+1)/(2n+1) sum_{k>K} k^4 exp(-pi k). The geometric-polynomial series is explicitly summable. For t>=T, exp(4t)>=exp(4T)(1+4(t-T)); hence the kth term is bounded by 2 pi² k^4 exp(9T-pi k² exp(4T)) exp(-(4pi k² exp(4T)-9)(t-T)). Integrate the polynomial (T+u)^(2n) against this exponential by the binomial theorem. These bounds yield a rigorous quadrature protocol using interval rectangles on the compact region. If L_n<=M_n<=U_n and 7 U_0 U_2<15 L_1², SU165 gives D2>0. No actual interval execution is claimed here.

Reference: Csordas and Varga, Constructive Approximation 4 (1988), 175–198, doi:10.1007/BF02075457. Historical sources: XiMomentos.lean, Numerics/Historical/jensen.py, SU161–SU165. Status: analytic error bounds derived; numerical certificate pending.

## SU166 executed interval experiment
Using mpmath.iv at 35 decimal digits, 65536 interval rectangles on [0,2], k=1..4, with positive omitted tails: M0 in [0.06211199,0.06216821], M1 in [0.00071731,0.00071843], M2 in [0.0000231255,0.0000231690], M3 in [0.00000116923,0.00000117177]. Direct interval evaluation with unrounded endpoints gives 15+R(3S-10) in [0.12792449814259,0.31296511359793], hence positive. For omitted k>=5 use k²>=5k and ratio <=(6/5)^4 exp(-5pi). For t>=2 split exp(-pi k² exp(8)) into two halves, bound one by exp(-pi exp(8)/2), the other by 2^(-k), sum k^4/2^k=150, and use decay rate >=1. Integrate polynomial (2+u)^(2n) exp(-u) exactly. Finite numerical interval result, not Lean checked; independent reproduction recommended. The simpler SU165 threshold is not needed. Universal Hankel positivity remains open.
