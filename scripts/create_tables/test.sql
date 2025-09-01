create or replace table raw.customers as( 
        id varchar,
        name varchar 
        );

copy into raw.customers (id, name)
from 'test/jaffle-shop-data/jaffle-data/raw_customers.csv'
file_format = (  
  type = 'CSV' 
  field_delimiter = ',' 
  skip_header = 1 );

create or replace table raw.orders as
( id varchar,
  customer varchar,
  ordered_at timestamp,
  store_id varchar,
  subtotal int,
  tax_paid int,
  order_total int
);

copy into raw.orders
(id,customer,ordered_at,store_id,subtotal,tax_paid,order_total)
from 'test/jaffle-shop-data/jaffle-data/raw_orders.csv'
file_format = (
  type = 'CSV'
  field_delimiter = ','
  skip_header = 1
);

create or replace table raw.items as
( id varchar,
  order_id varchar,
  sku varchar
);

copy into raw.items (id,order_id,sku)
from 'test/jaffle-shop-data/jaffle-data/raw_items.csv'
file_format = (
  type = 'CSV'
  field_delimiter = ','
  skip_header = 1
);

create or replace table raw.products as 
( sku varchar,
  name varchar,
  type varchar,
  price int,
  description varchar
);

copy into raw.products (sku,name,type,price,description)
from 'test/jaffle-shop-data/jaffle-data/raw_products.csv'
file_format = (
  type = 'CSV'
  field_delimiter = ','
  skip_header = 1
);

create or replace table raw.stores as
( id varchar,
  name varchar,
  opened_at datetime,
  tax_rate int
);

copy into raw.stores(id,name,opened_at,tax_rate)
from 'test/jaffle-shop-data/jaffle-data/raw_stores.csv'
file_format = (
  type = 'CSV'
  field_delimiter = ','
  skip_header = 1
);

create or replace table raw.supplies as
( id varchar,
  name varchar,
  cost int,
  perishable boolean,
  sku varchar
);


copy into raw.supplies (id,name,cost,perishable,sku)
from 'test/jaffle-shop-data/jaffle-data/raw_supplies.csv'
file_format = (
  type = 'CSV'
  field_delimiter = ','
  skip_header = 1
  );