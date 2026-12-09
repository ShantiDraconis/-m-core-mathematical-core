import numpy as np
from scipy.special import digamma
# Floating point only; no interval certification.
for N in [8,16,32,64,128,200]:
    k=np.arange(2,N+1)
    H=np.empty((len(k),len(k)))
    for i,a in enumerate(k):
        for j,b in enumerate(k[:i+1]):
            L=np.lcm(a,b)
            r=np.arange(1,L+1,dtype=float)
            w=(digamma((r+1)/L)-digamma(r/L))/L
            H[i,j]=H[j,i]=np.dot(w,(r%a)*(r%b)/(a*b))
    beta=np.log(k)/k
    D=1-beta@np.linalg.solve(H,beta)
    print(N,D,np.linalg.eigvalsh(H)[0],flush=True)
# Observed (N,D,lambda_min):
# 8 .02424452530652277 .014225610042022621
# 16 .0179362670202029 .003977263416390685
# 32 .014077011414988072 .0009976896535204953
# 64 .011392474680245734 .00028009617295717497
# 128 .009670345448261952 .00007264599945384197
# 200 .008930777787761968 .00003125490363722788
