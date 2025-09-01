
  
    
    

    create  table
      "db"."main"."dim_customers__dbt_tmp"
  
    as (
      -- 1. Section 1
WITH customers AS (
    SELECT *
    FROM "db"."main"."stg_jaffle_shop__customers"
),

-- 2. section 2
orders AS (
    SELECT *
    FROM "db"."main"."fct_orders"

),

-- 3. section 3
customer_orders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order,
        MAX(order_date) AS most_recent_order,
        COUNT(order_id) AS number_of_orders--,
        --sum(amount) as lifetime_value
    FROM orders
    GROUP BY 1
),

-- 4. final section
final AS (
    select
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    customer_orders.first_order,
    customer_orders.most_recent_order,
    customer_orders.number_of_orders--,
    --customer_orders.lifetime_value

    from customers

    left join customer_orders --using customer_id
        on customers.customer_id = customer_orders.customer_id
)

SELECT * FROM final
    );
  
  