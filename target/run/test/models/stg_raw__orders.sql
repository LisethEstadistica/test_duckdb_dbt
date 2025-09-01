
  
  create view "db"."main"."stg_raw__orders__dbt_tmp" as (
    SELECT 
    id AS order_id,
    customer AS customer_id,
    ordered_at AS order_date
    --status
FROM raw.orders
  );
