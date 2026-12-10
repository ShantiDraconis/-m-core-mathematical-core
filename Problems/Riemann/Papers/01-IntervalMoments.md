# Interval Certification of Riemann Xi Moments and Finite Hankel Margins

Tiago Fagliari — Shanti Draconis / M-Core

## Research manuscript

Define M_n=integral_0^infty t^(2n) Phi(t) dt with Phi(t)=sum_{k>=1} pi k²(2 pi k² exp(4t)-3) exp(5t-pi k² exp(4t)). Each summand is positive. Historical jensen.py and grupo3.py provide finite numerical experiments, not interval certificates.

For t>=0, the kth summand is bounded above by 2 pi² k^4 exp(9t-pi k² exp(4t)). For k>K, k²>=k and exp(4t)>=1, so on [0,T] the omitted integral is at most 2 pi² exp(9T) T^(2n+1)/(2n+1) sum_{k>K} k^4 exp(-pi k). The geometric-polynomial series is explicitly summable. For t>=T, exp(4t)>=exp(4T)(1+4(t-T)); hence the kth term is bounded by 2 pi² k^4 exp(9T-pi k² exp(4T)) exp(-(4pi k² exp(4T)-9)(t-T)). Integrate the polynomial (T+u)^(2n) against this exponential by the binomial theorem. These bounds yield a rigorous quadrature protocol using interval rectangles on the compact region. If L_n<=M_n<=U_n and 7 U_0 U_2<15 L_1², SU165 gives D2>0. No actual interval execution is claimed here.

Reference: Csordas and Varga, Constructive Approximation 4 (1988), 175–198, doi:10.1007/BF02075457. Historical sources: XiMomentos.lean, Numerics/Historical/jensen.py, SU161–SU165. Status: analytic error bounds derived; numerical certificate pending.
