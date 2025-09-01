import duckdb

conn = duckdb.connect(database='database/db.db')
conn.sql("""SELECT * FROM duckdb_tables""").show()
# conn.sql("""CREATE SCHEMA raw""")


# tablas de interes
conn.sql("""CREATE TABLE IF NOT EXISTS raw.customers AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_customers.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.orders AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_orders.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.items AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_items.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.products AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_products.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.supplies AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_supplies.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.stores AS (
                FROM read_csv('test/jaffle-shop-data/jaffle-data/raw_stores.csv')
            )""")

conn.sql("""CREATE TABLE IF NOT EXISTS raw.payment AS (
                FROM read_csv('D:/liseth/OneDrive/Documents/projects/database/test/test/jaffle-shop-data/jaffle-data/raw_payment.csv')
            )""")



# prueba  
conn.sql("""WITH TEMP AS (
                SELECT *, 1 AS HOLAA FROM raw.customers
                ),

            TEMP1 AS (
                SELECT *, 2 AS CHAO FROM raw.customers
            )

            SELECT a.*, b.CHAO
            FROM TEMP AS a
            LEFT JOIN TEMP1 AS b
                ON a.id = b.id
            """)


## test of information in each tables\
conn.sql("""FROM raw.customers""")
conn.sql("""FROM raw.orders""")



conn.sql("""WITH customers AS (
    SELECT
        id AS customer_id,
        string_split(name, ' ')[1] AS first_name,
        string_split(name, ' ')[2] AS last_name
    FROM raw.customers
),

orders AS (
    SELECT 
        id AS order_id,
        customer AS customer_id,
        ordered_at AS order_date
        --status
    FROM raw.orders

),

customer_orders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order,
        MAX(order_date) AS most_recent_order,
        COUNT(order_id) AS number_of_orders
    FROM orders
    GROUP BY 1
),

final AS (
    select
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    customer_orders.first_order,
    customer_orders.most_recent_order,
    customer_orders.number_of_orders

    from customers

    left join customer_orders --using customer_id
        on customers.customer_id = customer_orders.customer_id
)

SELECT * FROM final""")



# para verificar los valores contenidos
conn.sql("SHOW TABLES")
conn.sql("SELECT DISTINCT status FROM stg_stripe__payments")