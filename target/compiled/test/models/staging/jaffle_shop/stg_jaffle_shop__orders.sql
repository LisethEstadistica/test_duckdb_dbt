SELECT 
    id AS order_id,
    customer AS customer_id,
    ordered_at AS order_date
    --status
FROM "db"."raw"."orders"