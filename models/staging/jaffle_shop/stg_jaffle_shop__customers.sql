SELECT
    id AS customer_id,
    string_split(name, ' ')[1] AS first_name,
    string_split(name, ' ')[2] AS last_name
FROM {{ source('jaffle_shop', 'customers') }}