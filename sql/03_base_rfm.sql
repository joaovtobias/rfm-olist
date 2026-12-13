CREATE OR REPLACE VIEW vw_pedidos_validos AS
    WITH valor_itens AS (
        SELECT order_id,sum(price+freight_value) as valor_total
        FROM items
        GROUP BY order_id
    ),
    status_delivered AS (
        SELECT o.order_id,valor_total,o.purchase_timestamp::date as data_compra,customer_id
        FROM orders o
        JOIN valor_itens a ON o.order_id = a.order_id AND o.status = 'delivered'
    )
    SELECT c.customer_unique_id,sd.order_id,sd.data_compra,valor_total
        FROM status_delivered as sd
        JOIN customers as c ON sd.customer_id = c.customer_id;

SELECT order_id, COUNT(*)
FROM vw_pedidos_validos
GROUP BY order_id
HAVING COUNT(*) > 1;