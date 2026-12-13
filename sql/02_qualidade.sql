WITH orders_count AS (
    SELECT c.customer_unique_id,COUNT(o.order_id) as orders
    FROM customers as c
    LEFT JOIN orders as o
    ON c.customer_id = o.customer_id
    GROUP BY customer_unique_id
),
maisQue1 AS (
    SELECT orders,count(customer_unique_id) as countP
    FROM orders_count
    GROUP BY orders
    ORDER BY orders ASC
)

SELECT  ROUND(100 * SUM(CASE WHEN orders > 1 THEN countp ELSE 0 END) / SUM(countp),2) AS pct
FROM maisQue1;