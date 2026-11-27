--Quantas linhas tem cada tabela?
--Qual o período coberto pelos pedidos (primeira e última data)?
--Quantos clientes únicos existem? Atenção: confira a diferença entre customer_id e customer_unique_id.
--Quais são os valores possíveis de order_status e quantos pedidos há em cada um?
--Existem valores nulos em colunas críticas de orders?

SELECT COUNT(*) AS count_customers
FROM customers;

SELECT COUNT(*) AS count_items
FROM order_items;

SELECT COUNT(*) AS count_orders
FROM orders;

SELECT COUNT(*) AS count_geolocal
FROM geolocation;

SELECT COUNT(*) AS count_payment
FROM orders_payment;

SELECT COUNT(*) AS count_products
FROM products;

SELECT COUNT(*) AS count_reviews
FROM reviews;

SELECT COUNT(*) AS count_sellers
FROM sellers;

SELECT MIN(purchase_timestamp),MAX(purchase_timestamp)
FROM orders;

SELECT COUNT(DISTINCT customer_unique_id)
FROM customers;

SELECT status,COUNT(*) as qtd_pedidos
FROM orders
GROUP BY status;

SELECT *
FROM orders
WHERE order_id IS NULL
OR status IS NULL
OR purchase_timestamp IS NULL
OR customer_id IS NULL;