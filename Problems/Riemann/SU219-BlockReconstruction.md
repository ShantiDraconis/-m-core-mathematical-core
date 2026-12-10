# SU219 — Block reconstruction

Let D_N be the nonnegative decreasing squared BD distance. Let N_j be strictly increasing unbounded positive integers and L_j=log(N_j+2). Suppose L_{j+1}≤r L_j for a fixed r≥1 and L_{j+1}D_{N_{j+1}}−L_j D_{N_j}≤e_j, with e_j≥0 and Σe_j finite. Telescoping gives L_j D_{N_j}≤B=L_0 D_{N_0}+Σe_j. For N_j≤N<N_{j+1}, monotonicity yields D_N log(N+2)≤D_{N_j}L_{j+1}≤rB. For N<N_0, D_N≤1 gives D_N log(N+2)≤L_0. Thus K=max(L_0,rB) is a universal majorant and implies RH via BD. This transport is proved on paper; the arithmetic summable increment bound is OPEN, not inferred from finite data.

## Historical sources
### ShantiDraconis/atk-riemann-public@fe83a2cc3b1106a0f0851c8844ef2e0bf25e29db/research/r01-block-closure-proposal/README.md
# R01 — proposta de fechamento por um testemunho de bloco

O alvo é a cota incondicional D_N ≤ K/log(N+2) para a família concreta de Báez–Duarte. O estado permanece OPEN_MATH.

## O que construir

Use N_k=2^(2^k), L_k=log(N_k+2) e r_k=χ−P_(V_Nk)χ. Para cada k suficientemente grande, escolha coeficientes reais c_(k,i) para N_k<i≤N_(k+1) e forme

```text
w_k = (I − P_(V_Nk)) Σ_i c_(k,i) φ_i.
```

Defina A_k como a gramiana do bloco projetado, e d_k como o vetor de produtos internos desses geradores projetados com r_k. Para a combinação acima, ponha B_k=c_kᵀ A_k c_k e a_k=c_kᵀ d_k. Logo B_k=||w_k||² e a_k=⟨r_k,w_k⟩.

O lema a provar para a família concreta é que se podem escolher c_k com B_k>0 e erros ε_k≥0 somáveis de modo que, a partir de algum k₀,

```text
a_k²/B_k ≥ D_(N_k)·(1 − L_k/L_(k+1)) − ε_k/L_(k+1).
```

Há uma via suficiente com ε_k=0. Ganhos irregulares também podem ser tratados pelo [critério de déficits assinados](https://github.com/ShantiDraconis/atk-riemann-public/blob/b01ac4e83625d4cdff722f2f52f591232b1fa033/research/r01-signed-block-deficits/README.md). Se o resíduo já chegar a zero, a cauda fica zero e os índices finitos anteriores são cobertos por uma constante.

## Demonstração da implicação

Somar ao aproximante antigo o vetor (a_k/B_k)w_k dá um elemento de V_(N_(k+1)). A expansão exata da norma do erro fornece

```text
||r_k − (a_k/B_k)w_k||² = D_(N_k) − a_k²/B_k.
```

Pela minimalidade, D_(N_(k+1)) é no máximo esse erro. Multiplicando por L_(k+1) e usando a desigualdade do testemunho,

```text
L_(k+1) D_(N_(k+1)) ≤ L_k D_(N_k) + ε_k.
```

Se B = L_k₀ D_(N_k₀)+Σ_(k≥k₀) ε_k, então L_k D_(N_k)≤B. Para N_k≤N<N_(k+1), a monotonicidade de D e L_(k+1)≤2L_k dão D_N log(N+2)≤2B. Para os índices iniciais, D_N≤1. Assim, K=max(2B, log(N_k₀+2)) é uma constante admissível.

## Como avaliar a proposta

- Usar a [decomposição de Gram por blocos](https://github.com/ShantiDraconis/atk-riemann-public/blob/e797387accbb99301a6cf3ede10e4a332170c56f/research/r01-block-gram-bound/README.md) para obter A_k e d_k por complemento de Schur. Uma família explícita c_k permite provar a desigualdade em produtos escalares sem inverter A_k. A escolha ótima c_k=A_k⁻¹d_k pode servir de referência.
- Os testes finitos podem comparar candidatos e limitar a energia e o produto interno nesses blocos. A obrigação que fecha o gate é analítica e vale para todo k≥k₀ com controle uniforme ou somável do erro.
- Depois de demonstrado o lema material, transportar o majorante pelo lema existente `explicitGramRateTarget_iff_uniformLogDNBound` e auditar o produtor sem parâmetros e o certificado de densidade em Lean. As declarações da [branch Claude já auditada](https://github.com/ShantiDraconis/atk-riemann-public/blob/cc848f56029f099a770bddc334fb711a712eb67b/research/r01-claude-branches/README.md) são auxiliares para transporte e simetria. Ainda falta uma estimativa que as conecte a A_k e d_k.

A implicação do testemunho à cota uniforme está demonstrada em texto. A existência de tais testemunhos para os geradores concretos segue em aberto. Não houve novo build Lean.


### ShantiDraconis/atk-riemann-public@e797387accbb99301a6cf3ede10e4a332170c56f/research/r01-block-gram-bound/README.md
# R01 — cota suficiente por bloco de Gram

Registro de 21/11/2026. Esta nota demonstra a redução por blocos e fornece uma desigualdade concreta sobre os geradores. A desigualdade para os geradores de Báez–Duarte permanece OPEN_MATH.

## Redução exata

Sejam V_n os espaços gerados pelos primeiros n geradores, P_n suas projeções e r_n=χ−P_nχ, com D_n=||r_n||². Dados m>n, ortogonalize o bloco novo apenas em relação ao espaço antigo: u_k=(I−P_n)φ_k para n<k≤m. Defina A como a matriz de Gram dos u_k e d_k=⟨r_n,u_k⟩. Se o bloco ortogonalizado for independente, A é definida positiva e

```text
D_n − D_m = dᵀ A⁻¹ d.
```

De fato, V_m é a soma ortogonal de V_n e span(u_k). As equações normais para projetar r_n no segundo espaço são A c=d. A norma quadrática da projeção é cᵀAc=dᵀA⁻¹d. Para blocos dependentes, pode-se escolher uma base do span(u_k) e aplicar a mesma fórmula. Um bloco nulo tem ganho zero.

Em termos dos blocos da gramiana original, escreva G_m = [[G_n,B],[Bᵀ,C]] e b_m = [b_n; e]. Quando G_n é invertível, segue diretamente da definição de P_n que

```text
A = C − BᵀG_n⁻¹B,
d = e − BᵀG_n⁻¹b_n.
```

## Critério suficiente em escala logarítmica

Tome n_j=2^(2^j). Se para todo j suficientemente grande o ganho do bloco [n_j+1,n_(j+1)] satisfizer dᵀA⁻¹d ≥ D_(n_j)/2, então D_(n_j)≤2^(−(j−j₀))D_(n_j₀). Como log(n_j)=2^j log 2 e log(n_j+2)≤2 log(n_j) para n_j≥2, a conclusão é uma cota K/log(n_j+2). Para n_j≤N<n_(j+1), use D_N≤D_(n_j) e log(N+2)≤2 log(n_j+2). Os N iniciais ficam cobertos aumentando K.

Uma condição mais forte que pode ser testada diretamente é ||d||²≥λ_max(A)D_(n_j)/2, pois A⁻¹≥I/λ_max(A) na ordem de formas quadráticas. Alternativamente, basta exibir um único vetor c≠0 no bloco tal que

```text
|cᵀd|² ≥ (D_(n_j)/2) (cᵀAc),   cᵀAc > 0.
```

Essa forma segue de projetar r_n apenas na direção Σ c_k u_k. O fator 1/2 constante é uma hipótese suficiente. Ganhos irregulares podem ser tratados pelo [critério acumulado](https://github.com/ShantiDraconis/atk-riemann-public/blob/285874f28534eb8b5dba62817527a5aabafa0b45/research/r01-geometry-gain/README.md).

## Fronteira

A nova desigualdade a demonstrar é uma cota inferior do acoplamento do resíduo concreto com o bloco de novos geradores, em relação à energia desse bloco. Identidades de Gram e positividade isoladas permitem d=0 e por isso são insuficientes para essa estimativa. A redução acima é uma demonstração matemática em texto, ainda sem verificação Lean própria. A cota incondicional, a prioridade sobre uma prova dessa cota e o produtor explicitGramRateTarget_real continuam pendentes.
