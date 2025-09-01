
  
  create view "db"."main"."stg_sripe__payments__dbt_tmp" as (
    select
    id as payment_id,
    orderid as order_id,
    paymetmethod as payment_method,
    status,

    -- amount is stored in cents, convert it to dollars
    amount / 100 as amount,
    create_at as created_at

from raw.payment
  );
