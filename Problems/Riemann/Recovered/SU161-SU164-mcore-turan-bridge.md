# SU161–SU164 — M-Core moment bridge
Status: RH OPEN; no Lean build claimed.

Source audit: M-Core commit 720852d9375b74fa6717be2be66492a16c11324d, atk-kernel/ATK/XiMomentos.lean (mom, aXi_pos, hankel, mom_logconvexo), JensenTuran.lean (turan_iff_momentos), ProdutoresTN.lean (hankel_nao_toeplitz). The original integral moments are M_n, not the logarithmic moments m_n of SU125.

SU161. Import the mathematical content of mom_logconvexo: M_(n+1)^2 <= M_n M_(n+2). The positive integral kernel gives M_n>0.

SU162. Bind the missing external analytic premise to Csordas and Varga, Moment Inequalities and the Riemann Hypothesis, Constructive Approximation 4 (1988), 175–198, https://www.math.kent.edu/~varga/pub/paper_161.pdf . Their strict Turan inequality yields R_n=M_n M_(n+2)/M_(n+1)^2 < (2n+3)/(2n+1), invariant under positive scaling and rescaling of the integration variable. This is an analytic literature binding, not an imported Lean proof.

SU163. Combining R_0<3 with SU143 proves m_1>0 unconditionally for the actual xi kernel. Also m_0>0. Exact lower margin m_1=M_1^2(3-R_0)/(12 M_0^2). No numerical approximation needed.

SU164. D_2>0 requires 15+R_0(3 R_1-10)>0. The bounds 1<=R_0<3 and 1<=R_1<5/3 alone do not imply this: R_0=5/2, R_1=6/5 satisfy both bounds but give margin -1. Thus the next gate needs a coupled lower bound, not merely the existing Turan sandwich. Universal logarithmic Hankel positivity remains open; original Hankel positivity and Toeplitz PF2 are distinct. No claim of RH closure. All cancellation values are exact.
