# Análise de Vendas — E-commerce Brasileiro (Olist)

Análise em SQL do dataset público Brazilian E-Commerce Public Dataset by Olist (Kaggle): cerca de 100 mil pedidos de 2016 a 2018 em marketplaces brasileiros.

## Principais resultados

- **96.478 pedidos entregues**, receita de itens de **R$ 13,6 milhões** e ticket médio de **R$ 137,75** por pedido.
- Categoria líder: **beleza_saude**, com R$ 1,26 milhão em 9.670 itens. Em volume de itens, cama_mesa_banho lidera com 11.115.
- **São Paulo concentra R$ 5,07 milhões** de receita (40.501 pedidos), seguido por RJ (R$ 1,76 milhão) e MG (R$ 1,55 milhão).
- Cartão de crédito domina os pagamentos: R$ 12,54 milhões em 76.795 transações, média de 3,5 parcelas. Boleto soma R$ 2,87 milhões.
- Entrega média de **12,6 dias**, com **8,1% dos pedidos atrasados** em relação à estimativa. Nota média de avaliação: **4,09 de 5**.

## Decisões recomendadas

- **Atraso destrói a nota:** no prazo, 4,29; atrasado, 2,57. Prazo é produto, revisar estimativa por UF e vendedor.
- **Nordeste sofre:** CE espera 21,3 dias, 15,3% de atraso. Sem logística regional, crescer ali é comprar reclamação.
- **SP, RJ e MG são 63,4% da receita.** Problema nesses estados é problema de faturamento, operação desenhada pra eles primeiro.
- **Parcelamento sustenta o ticket:** 1x vale R$ 95,87; 10x, R$ 415,09. Cortar parcela derruba a compra junto.
- **Só 3,1% dos clientes voltam.** Crescer só com cliente novo é o caminho mais caro, recompra muda a economia.
- **Novembro salta +52%** sobre outubro. Estoque e logística se contratam antes do pico.
- **Frete é 14,2% da compra.** Política única de frete ou come margem ou mata conversão, tem que ser por região.

![Dashboard de vendas](results/dashboard.png)

![Receita mensal](results/receita_mensal.png)

![Top 10 categorias por receita](results/top_categorias.png)

## Estrutura

- `sql/consultas.sql` — consultas de receita mensal, categorias, UF, pagamentos e entregas.
- `results/` — gráficos gerados a partir das consultas.

## Dados e reprodução

Dataset: Brazilian E-Commerce Public Dataset by Olist, disponível no Kaggle. Baixe os CSVs, carregue as tabelas orders, order_items, customers, products, payments e reviews em PostgreSQL ou SQLite e execute as consultas de `sql/consultas.sql`.

## Tecnologias

SQL, PostgreSQL, Python, Git/GitHub.
