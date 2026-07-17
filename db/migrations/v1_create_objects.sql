CREATE DATABASE sales;

USE sales;

CREATE TABLE sales.sales_data (product_id int,customer_id int,price decimal,quantity int,timestamp timestamp);

CREATE INDEX ts ON sales.sales_data( timestamp);