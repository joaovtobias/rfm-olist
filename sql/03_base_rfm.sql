WITH anomalia_data AS (
    
    SELECT *
    FROM orders
    WHERE purchase_timestamp::date > approved_at
    OR approved_at::date > delivered_carrier_date
    OR delivered_carrier_date > delivered_customer_date
),status_delivered AS (
    SELECT *
    FROM orders
    WHERE order_id NOT IN(
        SELECT order_id
        FROM anomalia_data
    ) AND status = 'delivered'
)

SELECT *
FROM status_delivered;