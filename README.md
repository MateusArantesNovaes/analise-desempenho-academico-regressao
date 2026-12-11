# Análise de Desempenho Acadêmico de Estudantes

## Sobre o projeto

Este projeto investiga os fatores associados ao desempenho acadêmico de estudantes universitários por meio de técnicas de limpeza de dados, análise exploratória, regressão linear múltipla e inferência estatística.

O objetivo é identificar as variáveis relevantes para o desempenho acadêmico, quantificar suas associações com a nota final e avaliar a capacidade preditiva do modelo desenvolvido.

## Tecnologias e bibliotecas

**Python**
- Pandas
- NumPy
- Matplotlib
- Seaborn

**R**
- tidyverse
- tidymodels
- car
- GGally
- reglin

## Base de dados

A base de dados original contém 1.209 registros de estudantes, incluindo informações sobre hábitos de estudo, frequência às aulas, desempenho acadêmico anterior, horas de sono, tempo de deslocamento e características socioeconômicas.

A variável resposta utilizada na regressão é a nota final do estudante (`Nota_final`).

## Metodologia

### 1. Limpeza dos dados

- Identificação e remoção de registros duplicados.
- Padronização de variáveis e categorias.
- Investigação e tratamento de valores ausentes.
- Correção de inconsistências.
- Identificação e avaliação de outliers.
- Remoção de variáveis redundantes.
- Validação e exportação da base tratada.

### 2. Análise exploratória de dados (EDA)

- Estatística descritiva.
- Análises univariadas, bivariadas e multivariadas.
- Visualização das distribuições das variáveis.
- Análise de correlação.
- Comparação do desempenho acadêmico entre diferentes grupos de estudantes.
- Investigação das relações entre as variáveis explicativas e a nota final.

### 3. Regressão linear múltipla

A base foi dividida em amostras de treinamento (80%) e teste (20%), utilizando amostragem estratificada.

O modelo inicial foi ajustado e avaliado por meio dos seguintes procedimentos:

- Análise gráfica dos resíduos.
- Testes de normalidade e homocedasticidade.
- Teste de Durbin-Watson.
- Análise de multicolinearidade (VIF).
- Análise de alavancagem e distância de Cook.
- Análise de variância do tipo II (ANOVA).
- Seleção de variáveis pelo método Stepwise Backward, utilizando o AIC.
- Teste F parcial para comparação entre modelos.

O modelo final manteve três variáveis explicativas: horas de estudo semanais, faltas e média do semestre anterior.

### 4. Inferência estatística

Foram realizados testes de hipóteses, interpretação dos coeficientes, construção de intervalos de confiança de 95% e análise dos coeficientes padronizados.

| Variável | Coeficiente estimado | Coeficiente padronizado |
|---|---:|---:|
| Horas de estudo semanais | 0,0757 | 0,4867 |
| Média do semestre anterior | 0,2926 | 0,4480 |
| Faltas | -0,0684 | -0,1278 |

As horas de estudo semanais apresentaram a maior associação padronizada com a nota final, seguidas pela média do semestre anterior. O número de faltas apresentou uma associação negativa com o desempenho acadêmico.

### 5. Avaliação do desempenho preditivo

O modelo final foi avaliado utilizando a amostra de teste, não utilizada durante seu ajuste e seleção.

| Métrica | Resultado |
|---|---:|
| R² de treinamento | 0,4775 |
| R² de teste | 0,4920 |
| RMSE | 0,701 |
| MAE | 0,561 |
| Cobertura dos intervalos de predição de 95% | 94,61% |

As previsões apresentaram um erro absoluto médio de aproximadamente 0,56 pontos. A proximidade entre os coeficientes de determinação das amostras de treinamento e teste sugere uma capacidade satisfatória de generalização, sem indícios relevantes de sobreajuste na partição analisada.

## Principais conclusões

- As horas de estudo e o desempenho acadêmico anterior apresentaram associações positivas com a nota final.
- O número de faltas apresentou uma associação negativa com o desempenho acadêmico.
- O modelo reduzido apresentou desempenho preditivo razoável utilizando apenas três variáveis explicativas.
- A cobertura empírica dos intervalos de predição ficou próxima do nível nominal de 95%.
- A padronização dos coeficientes permitiu comparar a magnitude das associações entre variáveis com diferentes unidades de medida.

## Limitações

- Aplicabilidade limitada do teste de Durbin-Watson, devido à ordenação arbitrária dos identificadores dos estudantes.
- Limitações inferenciais decorrentes da seleção automática de variáveis.
- As associações identificadas não implicam necessariamente relações de causalidade.
- Parte considerável da variabilidade do desempenho acadêmico permanece não explicada pelo modelo.

## Reprodução do projeto

1. Instalar as bibliotecas de Python e os pacotes de R utilizados.
2. Executar o notebook de limpeza dos dados.
3. Executar o notebook de análise exploratória.
4. Executar o script de regressão linear em R.

A documentação disponível no repositório apresenta detalhadamente as decisões metodológicas, os procedimentos estatísticos e a interpretação dos resultados.

## Autor

**Mateus Arantes Novaes**

Graduando em Ciência de Dados pela Universidade Federal de Minas Gerais (UFMG).
