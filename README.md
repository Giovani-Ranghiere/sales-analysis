# Análise de Vendas — E-commerce Brasileiro (Olist)

Análise em SQL do dataset público Brazilian E-Commerce Public Dataset by Olist (Kaggle): cerca de 100 mil pedidos de 2016 a 2018 em marketplaces brasileiros.

## Principais resultados

- **96.478 pedidos entregues**, receita de itens de **R$ 13,6 milhões** e ticket médio de **R$ 137,75** por pedido.
- Categoria líder: **beleza_saude**, com R$ 1,26 milhão em 9.670 itens. Em volume de itens, cama_mesa_banho lidera com 11.115.
- **São Paulo concentra R$ 5,07 milhões** de receita (40.501 pedidos), seguido por RJ (R$ 1,76 milhão) e MG (R$ 1,55 milhão).
- Cartão de crédito domina os pagamentos: R$ 12,54 milhões em 76.795 transações, média de 3,5 parcelas. Boleto soma R$ 2,87 milhões.
- Entrega média de **12,6 dias**, com **8,1% dos pedidos atrasados** em relação à estimativa. Nota média de avaliação: **4,09 de 5**.

## Decisões recomendadas

- **Priorizar SP, RJ e MG na operação e no marketing:** juntos concentram a maior parte da receita; SP sozinho responde por R$ 5,07 milhões. Estoque, prazo e frete competitivos nessas UFs protegem o grosso do faturamento.
- **Proteger as categorias líderes:** beleza_saude e relogios_presentes lideram em receita; cama_mesa_banho lidera em volume. Ruptura de estoque ou queda de avaliação nessas categorias custa mais que nas demais, então merecem monitoramento semanal.
- **Incentivar cartão parcelado sem esconder o boleto:** o cartão concentra R$ 12,54 milhões com média de 3,5 parcelas, sinal de que parcelamento sustenta o ticket de R$ 137,75. O boleto, com R$ 2,87 milhões, segue relevante para quem não tem cartão.
- **Atacar o atraso de entrega:** 8,1% dos pedidos chegam depois do estimado, com entrega média de 12,6 dias. Revisar estimativas por UF e vendedor, e priorizar os corredores com maior atraso, tende a proteger a nota média de 4,09.
- **Preparar a operação para o pico de novembro:** a receita mensal salta no fim do ano, então estoque, atendimento e logística precisam de capacidade extra planejada antes do pico, não durante.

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
