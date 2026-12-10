# SU169 — Positive measure producer
Tiago Fagliari — Shanti Draconis

For a positive measure nu on [0,infinity) with all moments finite and infinite support, let m_n=int x^n dnu. Andreief's identity gives
D_r^(k) = (1/r!) int product_i x_i^k product_(i<j)(x_i-x_j)^2 dnu^r.
Proof: expand both Vandermonde determinants, integrate each product term by Fubini, and reindex permutations. All terms are integrable by finite moments. Choose r distinct positive support points and disjoint compact neighborhoods bounded away from zero; each has positive measure and the integrand is bounded below by a positive constant on their product. Hence D_r^(k)>0 for every r>=1,k>=0.
This is a sufficient criterion, not an independent construction of nu for xi. SU155 already makes such a construction equivalent to RH. The exact SU168 rational lower bound was independently recomputed using Python Fraction: 1042217842145811/10^27; validity of input moment enclosures remains a separate obligation.
