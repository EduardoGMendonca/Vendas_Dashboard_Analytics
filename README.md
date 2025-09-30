# Projeto de Análise de Vendas: Implementação e Dashboard no Power BI
Este projeto documenta todas as etapas da construção de um pipeline analítico de vendas, partindo da modelagem de dados em um banco relacional (PostgreSQL), passando por extrações com SQL, até a modelagem no Power BI com criação de medidas DAX e visualização de KPIs estratégicos. O objetivo principal foi fornecer uma visão clara sobre o desempenho de vendas da loja, focando em rentabilidade, comportamento de clientes e distribuição geográfica da receita.
Objetivo do Projeto
Este projeto visa:

* Estruturar um banco de dados de vendas com integridade relacional;
* Realizar consultas SQL para obtenção de dados consistentes;
* Aplicar boas práticas de modelagem tabular no Power BI;
* Construir visualizações interativas e informativas;
* Analisar a rentabilidade por categoria de produto;
* Identificar tendências temporais de faturamento;
* Avaliar a contribuição de diferentes estados para o faturamento total;
* Gerar insights acionáveis a partir de dados históricos de vendas.
Stack Tecnológica
| Componente | Ferramenta/Foco | Finalidade |
| :--- | :--- | :--- |
| Banco de Dados | PostgreSQL | Criação e manipulação das tabelas, consultas SQL |
| Linguagem de Consulta | SQL | Extração, junções e agregações de dados |
| Ferramenta de BI | Power BI Desktop | Modelagem de dados, criação de medidas DAX e dashboard |
| Linguagem de Métricas | DAX | Cálculos personalizados e medidas analíticas |

---

## Estrutura do Repositório

O repositório está organizado para separar o código-fonte (SQL), os arquivos do projeto (Power BI) e a documentação, seguindo a estrutura do repositório `Vendas_Dashboard_Analytics` no GitHub:

```

Vendas\_Dashboard\_Analytics/
├── powerbi/                  \# Arquivo principal do Power BI (.pbix)
├── sql/                      \# Scripts de criação e inserção de dados no PostgreSQL
├── assets/                   \# Imagens e screenshots para o README
└── README.md                 \# Documentação completa do projeto

```

---

## Modelagem do Banco de Dados
Foi desenvolvido um banco relacional simplificado chamado `loja_db`, contendo três tabelas principais:

| Tabela | Chave Primária | Relacionamentos |
| :--- | :--- | :--- |
| clientes | `id_cliente` | 1:N com `vendas` |
| produtos | `id_produto` | 1:N com `vendas` |
| vendas | `id_venda` | N:1 com `produtos` e `clientes` |

Essa estrutura permite múltiplas análises cruzadas, como total de vendas por estado, categoria, período e cliente.

### Métricas Criadas (Power BI)
As seguintes medidas DAX foram criadas:

| Métrica | Fórmula DAX |
| :--- | :--- |
| Faturamento Total | `Faturamento Total = SUM('public vendas'[valor_total])` |
| Quantidade de Vendas | `Quantidade de Vendas = SUM('public vendas'[quantidade])` |
| Lucro Total | `Lucro Total = SUMX('public vendas', 'public vendas'[valor_total] - (RELATED('public produtos'[custo]) * 'public vendas'[quantidade]))` |
| Quantidade de Clientes | `Quantidade de Clientes = DISTINCTCOUNT('public vendas'[id_cliente])` |


## Visão Geral do Dashboard
Abaixo estão os principais indicadores exibidos no painel do Power BI:

| Indicador | Valor |
| :--- | :--- |
| Faturamento Total | R$ 32.250,00 |
| Quantidade de Vendas | 17 |
| Quantidade de Clientes | 14 |
| Lucro Total | R$ 7.060,00 |

Além dos indicadores principais, o dashboard é dividido em quatro visualizações complementares:

* Tabela de Lucro e Faturamento por Categoria
* Gráfico de Linha: Tendência de Faturamento Mensal
* Gráfico de Pizza: Faturamento por Estado
* Cartões de KPIs

### Interpretações Estratégicas
1. Desempenho por Categoria de Produto
A análise de rentabilidade por categoria revela que:

| Categoria | Faturamento | Lucro Total | Margem (%) |
| :--- | :--- | :--- | :--- |
| Eletrônicos | R$ 20.100 | R$ 4.200 | 20,9% |
| Eletrodomésticos | R$ 10.800 | R$ 2.200 | 20,4% |
| Acessórios | R$ 1.350 | R$ 660 | 48,9% |

* Eletrônicos são responsáveis por mais de 60% do faturamento total, sendo a categoria mais representativa em receita.
* Acessórios possuem a maior margem de lucro proporcional, apesar de representarem apenas 4% do faturamento.
* **Estratégia sugerida:** aumentar a exposição e oferta de Acessórios pode gerar retorno incremental sem elevar significativamente os custos operacionais.

2. Tendência de Faturamento Mensal
A linha do tempo revela oscilações claras de faturamento:

* Existe um padrão mensal com picos em março e abril, seguidos por quedas acentuadas nos meses subsequentes.
* Em abril/2025, por exemplo, o faturamento ultrapassa R$ 5.500,00, sugerindo uma campanha, sazonalidade ou aumento pontual na demanda.
* **Recomendações:** Investigar causas de pico: promoções? Datas comemorativas? Alterações no mix de produtos? Planejar ações promocionais nos meses de menor faturamento para suavizar o fluxo de caixa e manter a operação estável.

3. Distribuição Geográfica do Faturamento

| Estado | Faturamento (R$) | Percentual |
| :--- | :--- | :--- |
| BA | 10.600 | 32,87% |
| SP | 5.700 | 17,67% |
| RS | 5.100 | 15,81% |
| MG | 4.100 | 12,71% |
| PE | 3.500 | 10,85% |
| RJ | 2.500 | 7,75% |
| PR | 750 | 2,33% |

* A Bahia lidera o faturamento com quase um terço de toda a receita.
* O faturamento é razoavelmente distribuído entre os estados, com exceção do Paraná, que possui presença marginal.
* **Recomendações:** Explorar canais de marketing digital geolocalizados para expandir operações nos estados com baixa penetração (como PR). Criar campanhas regionais personalizadas para SP e RS, onde há forte presença e possibilidade de fidelização.

4. Base de Clientes
* Foram realizadas 17 vendas para 14 clientes distintos, indicando que a maioria dos clientes fez apenas uma compra.
* Potencial de atuação em estratégias de fidelização e remarketing.
* **Recomendações:** Desenvolver programas de fidelidade ou e-mail marketing para estimular a recompra. Estabelecer um CRM básico para segmentação e ofertas personalizadas.

## Conclusão
Este projeto demonstra como a integração entre banco de dados relacional (PostgreSQL), linguagem SQL, ferramentas de BI (Power BI) e métricas DAX pode fornecer uma visão holística do negócio, desde o desempenho financeiro até aspectos operacionais e estratégicos. O dashboard construído oferece:

* Indicadores claros de desempenho financeiro;
* Análises por segmento de produto;
* Avaliação por região geográfica;
* Insights temporais sobre sazonalidade e comportamento do consumidor.

Este tipo de visualização e análise serve como apoio para tomada de decisão gerencial, planejamento de ações de marketing, definição de metas comerciais e priorização de investimentos.