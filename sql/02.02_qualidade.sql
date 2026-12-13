SELECT status,COUNT(*)
FROM orders as o
LEFT JOIN items as i ON o.order_id = i.order_id
WHERE order_item_id IS NULL
GROUP BY status;

SELECT COUNT(*)
FROM orders as o
LEFT JOIN payment as p ON o.order_id = p.order_id
WHERE value IS NULL;

SELECT o.order_id
FROM orders as o
LEFT JOIN payment as p ON o.order_id = p.order_id
GROUP BY o.order_id
HAVING COUNT(*) > 1;

SELECT COUNT(*)
FROM orders
WHERE purchase_timestamp::date > approved_at;


SELECT COUNT(*)
FROM orders
WHERE approved_at::date > delivered_carrier_date;

SELECT COUNT(*)
FROM orders
WHERE delivered_carrier_date > delivered_customer_date;


SELECT count(*)
FROM items
WHERE price = 0;

SELECT count(*)
FROM items
WHERE freight_value = 0;

SELECT o.status,count(*)
FROM payment as p
INNER JOIN orders as o ON p.order_id = o.order_id
WHERE value = 0
group by o.status;


