WITH pagamento_itens AS (
    SELECT order_id,sum(price) as sum_p,
    sum(price + freight_value) as sum_t
    FROM items
    GROUP BY order_id
),pagamento_payment AS (
    SELECT order_id, sum(value) as sum_v
    FROM payment
    GROUP BY order_id
)
SELECT AVG(CASE WHEN ABS(sum_t- sum_v) > 0.01 THEN 1 ELSE 0 END) * 100 as pct_diff,
AVG(ABS(sum_t - sum_v)) as avg_diff
FROM orders o
JOIN pagamento_itens i ON o.order_id = i.order_id
JOIN pagamento_payment p ON o.order_id = p.order_id
WHERE status = 'delivered';

WITH pagamento_itens AS (
    SELECT order_id,sum(price) as sum_p,
    sum(price + freight_value) as sum_t
    FROM items
    GROUP BY order_id
),pagamento_payment AS (
    SELECT order_id, sum(value) as sum_v
    FROM payment
    GROUP BY order_id
)
SELECT AVG(ABS(sum_t - sum_v)) as avg_diff,
PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY ABS(sum_t - sum_v) ASC) as median_diff,
COUNT(*) as count_diff,
SUM(CASE WHEN sum_t > sum_v THEN 1 ELSE 0 END) as count_discount,
SUM(CASE WHEN sum_v > sum_t THEN 1 ELSE 0 END) as count_juros
FROM orders o
JOIN pagamento_itens i ON o.order_id = i.order_id
JOIN pagamento_payment p ON o.order_id = p.order_id
WHERE status = 'delivered'
AND ABS(sum_t - sum_v) > 0.01;


WITH pagamento_itens AS (
    SELECT order_id,sum(price) as sum_p,
    sum(price + freight_value) as sum_t
    FROM items
    GROUP BY order_id
),pagamento_payment AS (
    SELECT order_id, sum(value) as sum_v
    FROM payment
    GROUP BY order_id
)
SELECT *
FROM orders o
JOIN pagamento_itens i ON o.order_id = i.order_id
JOIN pagamento_payment p ON o.order_id = p.order_id
WHERE status = 'delivered'
AND ABS(sum_t - sum_v) > 0.01
AND sum_v = 0;

SELECT p.order_id, p.sequential, p.type, p.value
FROM payment p
WHERE p.order_id IN (
    SELECT p2.order_id
    FROM payment p2
    JOIN orders o ON o.order_id = p2.order_id
    WHERE p2.value = 0 AND o.status = 'delivered'
)
ORDER BY p.order_id, p.sequential;


WITH pagamento_itens AS (
    SELECT order_id,sum(price) as sum_p,
    sum(price + freight_value) as sum_t
    FROM items
    GROUP BY order_id
),gasto_cliente AS (
    SELECT c.customer_unique_id,sum(sum_p) as sum_p_total,sum(sum_t) as sum_t_total
    FROM pagamento_itens as i
    JOIN orders o ON i.order_id = o.order_id AND o.status = 'delivered'
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY customer_unique_id
),quintis AS(
    SELECT customer_unique_id,
    NTILE(5) OVER(ORDER BY sum_p_total) as q_price,
    NTILE(5) OVER(ORDER BY sum_t_total) as q_total
    FROM gasto_cliente
)
SELECT AVG(CASE WHEN q_price != q_total THEN 1 ELSE 0 END) * 100 as pct_quantil
FROM quintis
