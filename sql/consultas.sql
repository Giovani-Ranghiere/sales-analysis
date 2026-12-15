-- Análise de vendas Olist (PostgreSQL / SQLite)
-- Tabelas: orders, order_items, customers, products, payments, reviews

-- 1. Receita mensal (pedidos entregues)
SELECT substr(o.order_purchase_timestamp, 1, 7) AS mes,
       count(DISTINCT o.order_id) AS pedidos,
       round(sum(i.price), 2) AS receita
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY mes ORDER BY mes;

-- 2. Top 10 categorias por receita
SELECT p.product_category_name AS categoria,
       count(*) AS itens,
       round(sum(i.price), 2) AS receita,
       round(avg(i.price), 2) AS preco_medio
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY categoria ORDER BY receita DESC LIMIT 10;

-- 3. Receita por UF do cliente
SELECT c.customer_state AS uf,
       count(DISTINCT o.order_id) AS pedidos,
       round(sum(i.price), 2) AS receita
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY uf ORDER BY receita DESC LIMIT 10;

-- 4. Formas de pagamento
SELECT payment_type AS tipo, count(*) AS transacoes,
       round(sum(payment_value), 2) AS valor,
       round(avg(payment_installments), 2) AS parcelas_media
FROM payments GROUP BY tipo ORDER BY valor DESC;

-- 5. Prazo e atraso de entrega
SELECT round(avg(julianday(order_delivered_customer_date)
                 - julianday(order_purchase_timestamp)), 1) AS dias_medio,
       round(100.0 * avg(order_delivered_customer_date
                         > order_estimated_delivery_date), 1) AS pct_atraso
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
