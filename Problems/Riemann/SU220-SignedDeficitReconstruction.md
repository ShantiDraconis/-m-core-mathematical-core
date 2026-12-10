# SU220 — Signed deficit reconstruction

For N_j=2^(2^j), set L_j=log N_j, X_j=L_j D_{N_j}. If any D vanishes, the tail vanishes. Otherwise let g_j=1-D_{N_{j+1}}/D_{N_j} in [0,1). Then X_{j+1}=2(1-g_j)X_j exactly. Hence sup X_j finite iff sup_m Σ_{j<m} log(2(1-g_j)) finite. A sufficient condition is sup_m Σ_{j<m}(1-2g_j) finite, by log t≤t−1. This permits signed cancellation, not merely absolute summability. More generally RH is equivalent to Σg_j=∞ (or a unit gain), by the product identity and −log(1−g) comparable to g when g≤1/2. These are paper proofs, not independent arithmetic estimates. A positive floor D_j→d>0 forces g_j→0 and X_j→∞. The missing step is an unconditional upper bound on signed cumulative deficits for the concrete generators. No Lean compilation performed.

## Historical sources
### ShantiDraconis/atk-riemann-public@b01ac4e83625d4cdff722f2f52f591232b1fa033/research/r01-signed-block-deficits/README.md
# R01 — balanço exato dos déficits em blocos

Registro de 21/11/2026. O produtor incondicional permanece OPEN_MATH.

Sejam N_k=2^(2^k), L_k=log(N_k+2) e Q_k=L_k D_(N_k). Para o ganho
Δ_k=D_(N_k)−D_(N_(k+1)), defina o déficit assinado

```text
e_k = (L_(k+1)−L_k) D_(N_k) − L_(k+1) Δ_k.
```

Então e_k=Q_(k+1)−Q_k. Logo, para todo j≥k₀,

```text
Q_j = Q_(k₀) + Σ_{k=k₀}^{j−1} e_k.
```

A cota uniforme do R01 equivale a haver um teto uniforme para as somas
parciais assinadas. Para a implicação à cota global, se
N_j≤N<N_(j+1), use monotonicidade de D e
L_(j+1)≤2L_j, que segue de N_(j+1)=N_j². Isso dá
D_N log(N+2)≤2Q_j. Os índices iniciais são finitos.
A implicação inversa decorre da cota nos próprios N_j.

Somar apenas as partes positivas é suficiente e pode perder cancelamentos.
Por exemplo, no modelo abstrato Q_j alternando entre 1 e 3/2 a partir
de j=1, D_(N_j)=Q_j/L_j é decrescente, pois L_(j+1)>(3/2)L_j
para N_j≥4. A cota logarítmica vale, mas Σ max(e_j,0) diverge.
Esse modelo ilustra a diferença lógica entre as duas condições.

No problema concreto, substitui-se Δ_k pela energia de projeção do
[bloco de Gram](https://github.com/ShantiDraconis/atk-riemann-public/blob/e797387accbb99301a6cf3ede10e4a332170c56f/research/r01-block-gram-bound/README.md).
A obrigação pendente é estabelecer o teto para as somas assinadas
desses blocos específicos. O resultado acima é uma equivalência
demonstrada em texto e ainda sem build Lean próprio.

## Escala da contração

Se N_k=2^k, uma contração fixa de fator 1/2 força D_(N_k)=O(1/N_k).
Se N_k=2^(2^k), o mesmo fator dá D_(N_k)=O(1/log N_k). Na segunda malha,
a igualdade-modelo D_(N_k)=c/log N_k satisfaz exatamente a redução
pela metade e permanece na escala do piso logarítmico. A compatibilidade
em ordem não fornece uma estimativa do ganho real.

A nota é pública. Os repositórios privados permanecem fechados.


### ShantiDraconis/atk-riemann-public@285874f28534eb8b5dba62817527a5aabafa0b45/research/r01-geometry-gain/README.md
# R01 — comparação de geometrias e critério exato de ganho

## Resultados mais próximos localizados

| Geometria | Evidência | Distância até o R01 |
|---|---|---|
| Gram e coeficientes finitos | O resíduo ótimo é D_N = 1 − b_Nᵀ G_N⁻¹ b_N. Por minimalidade, qualquer família de coeficientes com taxa logarítmica fornece a do ótimo. | Falta a cota uniforme para alguma família concreta ou para o ótimo. |
| Hilbert e ganhos sucessivos | [LeisDeGanho.lean](https://github.com/ShantiDraconis/atk-math-core-public/blob/751835c6e1aa915d261828e5a120345bc5d2462c/imports/M-Core/atk-kernel/ATK/LeisDeGanho.lean), commit de desenvolvimento a91190f. A lei logarítmica por passo implica densidade; sob PisoLog, uma lei com constante c>1 é incompatível com o piso. | A hipótese de ganho permanece sem prova. Um ganho por passo com c=1 é suficiente para a taxa, conforme a demonstração abaixo. |
| Mellin na reta crítica | A expressão integral do erro dá a mesma norma quadrática. | Falta um majorante na linha 1/2 com constante uniforme. |
| Mellin ponderado fora da reta | [BDTaxa.lean](https://github.com/ShantiDraconis/atk-math-core-public/blob/751835c6e1aa915d261828e5a120345bc5d2462c/imports/M-Core/atk-kernel/ATK/ZeroClasses/BDTaxa.lean) fornece taxa em potência sob SemZeros θ e 0<δ<σ−θ. | O expoente admissível desaparece no ponto θ=σ=1/2. |
| Piso de Burnol na classe restrita | [BDBurnolL1.lean](https://github.com/ShantiDraconis/atk-math-core-public/blob/751835c6e1aa915d261828e5a120345bc5d2462c/imports/M-Core/atk-kernel/ATK/ZeroClasses/BDBurnolL1.lean), commit f1717be. A classe com norma ℓ¹ dos coeficientes ≤N^A tem piso de ordem logarítmica. | Um piso controla a distância por baixo. A cota superior ainda é necessária. |
| Parametrizações geométricas | Uma geometria que produz coeficientes alimenta a mesma norma do resíduo. Uma mudança unitária preserva a distância ao subespaço. | A parametrização deve produzir uma desigualdade nova para esses coeficientes. |

## Demonstração do critério de ganho acumulado

Seja V_N o espaço dos N primeiros geradores e r_N=χ−P_{V_N}χ. Para o próximo gerador φ, ponha u_N=φ−P_{V_N}φ. Se u_N≠0, então V_(N+1)=V_N⊕span(u_N). Pela identidade de Pitágoras,

```text
D_N − D_(N+1) = |⟨r_N,u_N⟩|²/||u_N||².
```

Se u_N=0, o ganho é zero. Se D_N chega a zero, todos os resíduos posteriores são zero e uma constante finita cobre os índices anteriores. Caso contrário, defina η_N=(D_N−D_(N+1))/D_N, com 0≤η_N<1. Para N≥N₀, iterar D_(j+1)=(1−η_j)D_j dá

```text
−log(D_N/D_N₀)=Σ_{j=N₀}^{N−1} −log(1−η_j).
```

Assim, a taxa do R01 equivale a existir C tal que, para todo N≥N₀,

```text
Σ_{j=N₀}^{N−1} −log(1−η_j) ≥ log log(N+2) − C.
```

A equivalência segue ao exponenciar. Os índices finitos iniciais podem ser cobertos aumentando K. Essa forma permite grandes variações dos ganhos individuais.

Uma condição suficiente mais forte é η_j ≥ 1/((j+2)log(j+2)) a partir de N₀. Com −log(1−η)≥η e a comparação da soma com a integral da função decrescente 1/(x log x), obtém-se

```text
D_N ≤ D_N₀·log(N₀+2)/log(N+2).
```

A condição acumulada é o alvo exato. Ela ainda precisa ser demonstrada para os geradores concretos. O critério acima foi demonstrado em texto. O gate quantitativo permanece OPEN_MATH.

## Cobertura

A busca examinou mensagens de commits e módulos selecionados de Gram, coeficientes, erro ponderado, piso e ganho entre as branches já enumeradas. Esta rodada amplia a comparação matemática, com inspeção seletiva de conteúdo. Nenhum novo build foi executado. A publicação vincula fontes já públicas e mantém os repositórios privados fechados.
