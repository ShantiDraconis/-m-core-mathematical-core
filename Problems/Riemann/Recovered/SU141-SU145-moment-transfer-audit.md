# SU141–SU145: exact moment-transfer audit for Riemann xi

Status: research note; RH OPEN. No Lean build or universal positivity certificate is claimed.

Let F(z)=xi(1/2+sqrt(z)), an entire function by the functional equation, and let M_n be the even moments of the positive Riemann xi kernel in the cosh representation. Set a_n=M_n/(2n)! and F'/F=sum_{n>=0}(-1)^n m_n z^n locally.

## SU141 — exact low-order identities
m_0=M_1/(2M_0).
m_1=(3M_1^2-M_0 M_2)/(12M_0^2).
m_2=(30M_1^3-15M_0 M_1 M_2+M_0^2 M_3)/(240M_0^3).
D_2=m_0 m_2-m_1^2=(15M_1^2 M_2+3M_0 M_1 M_3-10M_0 M_2^2)/(1440M_0^3).
These follow by formal coefficient comparison and exact rational algebra.

## SU142 — obstruction to generic moment transfer
Take the positive probability measure on the squared integration variable with masses 99/100 at 1 and 1/100 at 100. Then M_0=1, M_1=199/100, M_2=10099/100.
Hence m_1=(3*199^2-10099*100)/(12*10000)=-891097/120000.
Thus positivity of the original moment matrices does not imply positivity of the logarithmic moment matrices. This example is not the Riemann kernel. By continuity the obstruction also holds for sufficiently narrow smooth positive approximations of the atoms.

## SU143 — exact variance threshold
Normalize the original positive measure to probability and write X=t^2, mu=E[X]. Then m_1=(2 mu^2-Var(X))/12. Thus m_1 is nonnegative iff Var(X)<=2 mu^2.

## SU144 — sufficient second determinant bound
Cauchy–Schwarz gives M_1 M_3>=M_2^2. Consequently
D_2 >= M_2(15 M_1^2-7 M_0 M_2)/(1440 M_0^3).
In particular M_0 M_2/M_1^2<=15/7 suffices for both m_1>=0 and D_2>=0. This is a sufficient low-order bound, not a universal Hankel certificate.

## SU145 — terminal gate
If all Hankel matrices (m_{i+j}) and shifted Hankel matrices (m_{i+j+1}) are positive semidefinite, the Stieltjes moment theorem supplies a positive measure. Analyticity of F'/F near the origin bounds moment growth exponentially, forcing compact support. The local generating function then equals the Stieltjes transform integral of 1/(1+xz), which extends holomorphically away from the negative real axis. Every zero of F produces a pole of F'/F, so all zeros of F are negative real, implying RH. The positive measure gives a bounded self-adjoint multiplication operator. Atom weights encode pole residues after the reciprocal-variable transformation; spectral multiplicity is not automatically the same as zero multiplicity.

OPEN: prove universal Hankel positivity specifically for the xi kernel. Neither positivity of the original moments nor the finite low-order bounds discharge this gate.

Structural convention: zero in coefficient identities means exact algebraic cancellation, never truncation; formal tails are retained coefficientwise. Formal series do not establish new zeros of the classical zeta function.
