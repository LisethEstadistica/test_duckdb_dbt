
  
  create view "db"."main"."stg_jaflle_shop__customers__dbt_tmp" as (
    SELECT
    id AS customer_id,
    string_split(name, ' ')[1] AS first_name,
    string_split(name, ' ')[2] AS last_name
FROM raw.customers
  );
