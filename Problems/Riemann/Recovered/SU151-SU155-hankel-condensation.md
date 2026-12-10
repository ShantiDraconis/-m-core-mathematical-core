# SU151–SU155 — Hankel condensation and exact positivity gate

Status: RH OPEN. Continuation of SU141–SU145. No numerical quadrature or Lean certification is claimed.

SU151. Let D_n^(k)=det(m_(i+j+k)) for 0<=i,j<n, with D_0^(k)=1. Desnanot–Jacobi gives D_(n+1)^(k) D_(n-1)^(k+2)=D_n^(k) D_n^(k+2)-(D_n^(k+1))^2. This is a polynomial identity, including singular cases.

SU152. Whenever D_(n-1)^(k+2), D_n^(k), D_n^(k+2) are strictly positive, define q=(D_n^(k+1))^2/[D_n^(k) D_n^(k+2)]. Then D_(n+1)^(k)=D_n^(k) D_n^(k+2)(1-q)/D_(n-1)^(k+2). Strict positivity is equivalent to q<1. Condensation alone does not establish this inequality.

SU153. Finite positivity does not propagate automatically. Take m_0=1,m_1=1,m_2=2,m_3=5,m_4=13. Then D_2^(0)=1, D_2^(1)=1, D_2^(2)=1, D_3^(0)=0. Replacing m_4 by 25/2 gives D_2^(2)=0 and D_3^(0)=-1/2; replacing it by 51/4 gives D_2^(2)=1/2 and D_3^(0)=-1/4. Thus even strict positivity of all three adjacent size-two determinants does not imply positivity at size three. These are abstract sequences, not xi coefficients.

SU154. Exact second determinant criterion from SU141: R=M_0 M_2/M_1^2, S=M_1 M_3/M_2^2. D_2=M_1^2 M_2[15+R(3S-10)]/(1440 M_0^3). Hence D_2>0 iff S>10/3-5/R. No discarded Cauchy–Schwarz remainder. Previous numerical estimates are not used as certified bounds.

SU155. Strict Hankel positivity is equivalent to RH for the xi logarithmic moments. Sufficiency is SU145. For necessity assume RH, and use the genus-zero canonical product for F(z)=xi(1/2+sqrt(z)), of order 1/2. Writing its distinct negative zeros as -r_j, r_j>0, with multiplicities h_j, gives m_n=sum_j h_j/r_j^(n+1). The positive measure sum_j (h_j/r_j) delta_(1/r_j) has infinitely many distinct positive support points, since xi has infinitely many zeros and finite multiplicities. For every nonzero real polynomial p, both integrals of p(x)^2 and x p(x)^2 are strictly positive. Hence both Hankel families are positive definite. This proves equivalence, not RH.

OPEN: prove q<1 or an independent universal positivity criterion for the actual xi moments. No finite determinant test suffices by itself. All displayed zero values are exact algebraic cancellations, not truncations.
