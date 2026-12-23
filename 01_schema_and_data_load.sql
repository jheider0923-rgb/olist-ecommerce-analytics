create database if not exists olist_ecommerce;
USE	Olist_ecommerce;

create table category_translation (
product_category_name varchar(100),
product_category_name_english varchar(100)
);

create table customers(
	customer_id varchar(50) primary key,
    customer_unique_id varchar(50),
    customer_zip_code_prefix varchar(10),
    customer_city varchar(100),
    customer_state varchar(5)
);

create table products(
	product_id varchar(50) primary key,
    product_category_name varchar(100),
    product_name_lenght int,
    product_photos_qty int,
    produtc_weight_g int,
    producto_lenght_cm int,
    product_height_cm int,
    product_width_cm int
);

create table orders(
	order_id varchar(50) primary key,
    customer_id varchar(50),
    order_status varchar(20),
    order_purchase_timestamp datetime,
    order_approved_at datetime,
    order_delivered_carrier_date datetime,
    order_delivered_customer_date datetime,
    order_estimated_delivered_date datetime
);

Select * from category_translation limit 10;

USE olist_ecommerce;

CREATE TABLE IF NOT EXISTS order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10, 2),
    freight_value DECIMAL(10, 2),
    PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE IF NOT EXISTS order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10, 2)
);

CREATE TABLE IF NOT EXISTS order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);

CREATE TABLE IF NOT EXISTS sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(10),
    seller_city VARCHAR(100),
    seller_state VARCHAR(5)
);

set global local_infile = 1;

USE olist_ecommerce;

-- 1. Cargar Clientes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 2. Cargar Vendedores
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3. Cargar Productos
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, @cat, @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET
product_category_name = NULLIF(@cat, ''),
product_name_lenght = NULLIF(@name_len, ''),
product_description_lenght = NULLIF(@desc_len, ''),
product_photos_qty = NULLIF(@photos, ''),
product_weight_g = NULLIF(@weight, ''),
product_length_cm = NULLIF(@length, ''),
product_height_cm = NULLIF(@height, ''),
product_width_cm = NULLIF(@width, '');

-- 4. Cargar Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, @purchase, @approved, @carrier, @customer, @estimated)
SET
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@customer, ''),
order_estimated_delivery_date = NULLIF(@estimated, '');

-- 5. Cargar Ítems de Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 6. Cargar Pagos
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- 1. Cargar Clientes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 2. Cargar Vendedores
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3. Cargar Productos
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, @cat, @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET
product_category_name = NULLIF(@cat, ''),
product_name_lenght = NULLIF(@name_len, ''),
product_description_lenght = NULLIF(@desc_len, ''),
product_photos_qty = NULLIF(@photos, ''),
product_weight_g = NULLIF(@weight, ''),
product_length_cm = NULLIF(@length, ''),
product_height_cm = NULLIF(@height, ''),
product_width_cm = NULLIF(@width, '');

-- 4. Cargar Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, @purchase, @approved, @carrier, @customer, @estimated)
SET
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@customer, ''),
order_estimated_delivery_date = NULLIF(@estimated, '');

-- 5. Cargar Ítems de Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 7. Cargar Reseñas
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, @title, @msg, @creation, @answer)
SET
review_comment_title = NULLIF(@title, ''),
review_comment_message = NULLIF(@msg, ''),
review_creation_date = NULLIF(@creation, ''),
review_answer_timestamp = NULLIF(@answer, '');

USE olist_ecommerce;

-- 1. Recrear products para asegurar nombres exactos de columnas y cargar
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, @cat, @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET
product_category_name = NULLIF(@cat, ''),
product_name_lenght = NULLIF(@name_len, ''),
product_description_lenght = NULLIF(@desc_len, ''),
product_photos_qty = NULLIF(@photos, ''),
product_weight_g = NULLIF(@weight, ''),
product_length_cm = NULLIF(@length, ''),
product_height_cm = NULLIF(@height, ''),
product_width_cm = NULLIF(@width, '');

-- 2. Cargar Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, @purchase, @approved, @carrier, @customer, @estimated)
SET
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@customer, ''),
order_estimated_delivery_date = NULLIF(@estimated, '');

-- 3. Cargar Ítems de Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 4. Limpiar reseñas parciales y cargar order_reviews completo (con ESCAPED BY '')
TRUNCATE TABLE order_reviews;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, @title, @msg, @creation, @answer)
SET
review_comment_title = NULLIF(@title, ''),
review_comment_message = NULLIF(@msg, ''),
review_creation_date = NULLIF(@creation, ''),
review_answer_timestamp = NULLIF(@answer, '');



USE olist_ecommerce;

-- 1. Recrear orders con los nombres exactos y cargar
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, @purchase, @approved, @carrier, @customer, @estimated)
SET
order_purchase_timestamp = NULLIF(@purchase, ''),
order_approved_at = NULLIF(@approved, ''),
order_delivered_carrier_date = NULLIF(@carrier, ''),
order_delivered_customer_date = NULLIF(@customer, ''),
order_estimated_delivery_date = NULLIF(@estimated, '');

-- 2. Cargar Ítems de Órdenes
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3. Cargar Reseñas
TRUNCATE TABLE order_reviews;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, @title, @msg, @creation, @answer)
SET
review_comment_title = NULLIF(@title, ''),
review_comment_message = NULLIF(@msg, ''),
review_creation_date = NULLIF(@creation, ''),
review_answer_timestamp = NULLIF(@answer, '');

-- 4. Verificar que las 8 tablas tengan sus filas
SELECT 'category_translation' AS tabla, COUNT(*) AS filas FROM category_translation
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;