SELECT order_id,count(*) as total_duplicates
FROM orders
GROUP BY order_id
HAVING count(*) > 1;

SELECT *
FROM items;
