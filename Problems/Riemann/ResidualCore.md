# RH residual core — working mathematical manuscript
Status: proofs in text, not kernel certified. RH remains open.
Source definition: https://github.com/ShantiDraconis/M-Core/blob/0327a00235dccd66766ad883a0f47c585e26a2d8/atk-kernel/ATK/Conditional/Riemann.lean
Let H=L²(0,∞), χ=1_(0,1], ρ_n(t)={1/(nt)}, V_N=span(ρ_1,...,ρ_N), r_N=χ-P_VN χ and D_N=||r_N||².
## Projection
W_N=V_2N ∩ V_N^⊥. Orthogonal decomposition gives r_2N=(I-P_WN)r_N and D_N-D_2N=||P_WN r_N||².
For α_j=(D_2^j-D_2^(j+1))/D_2^j when the denominator is positive, D_2^J=D_1 ∏(1-α_j). A zero factor or divergence of Σα_j suffices for D_N→0, by 1-x≤exp(-x) and monotonicity. The bound α_j≥c/j is OPEN.
## Gram
G_mn=∫_0^∞ {x/m}{x/n} dx/x². Scaling gives G_dm,dn=G_mn/d. Linear independence follows from the successive first jumps at x=1,2,...,N. Hence G is positive definite. b_n=(log n+1-γ)/n and G_nn=(log(2π)-γ)/n. D_N=1-bᵀG⁻¹b. With G_2N=[A B; Bᵀ C], b=(u,v), S=C-BᵀA⁻¹B, h=v-BᵀA⁻¹u, block elimination gives D_N-D_2N=hᵀS⁻¹h.
## Mellin obstruction
For 0<Re s<1, Mellin(ρ_n)(s)=-ζ(s)n^(-s)/s. If ζ(s)=0 and σ=Re s>1/2, every residual E has Mellin(E)(s)=1/s. On (1,∞), E=-a/t where a=Σc_n/n. Cauchy–Schwarz on (0,1) and exact integration on (1,∞) yield the sharper bound
D_N ≥ 1/[|s|²((2σ-1)^(-1)+|1-s|^(-2))].
Indeed the two contributions are bounded by ||E||_(0,1)/√(2σ-1) and |a|/|1-s|, then apply two-dimensional Cauchy–Schwarz. Thus D_N→0 excludes right-hand zeros, and functional equation symmetry excludes left-hand zeros.
## Spectral route
Mellin Plancherel gives D_N=inf_c (1/2π)∫ |1+ζ(s)Σc_n n^(-s)|²/|s|² dτ, s=1/2+iτ. The classical candidate M_N=Σ μ(n)(1-log n/log N)n^(-s), N≥2, gives an upper bound by replacing the numerator with |1-ζ(s)M_N(s)|². No convergence is asserted.
Reference: Báez-Duarte, A strengthening of the Nyman–Beurling criterion for the Riemann hypothesis, https://arxiv.org/abs/math/0202141.
