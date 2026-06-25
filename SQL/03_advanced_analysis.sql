DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);


DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);


DROP TABLE IF EXISTS sellers;
CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);



DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2)
);


DROP TABLE IF EXISTS order_payments;
CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value NUMERIC(10,2)
);


DROP TABLE IF EXISTS order_reviews;
CREATE TABLE order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);


DROP TABLE IF EXISTS geolocation;
CREATE TABLE geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat NUMERIC(10,8),
    geolocation_lng NUMERIC(11,8),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);


DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);



-----Repeat Customers

SELECT
COUNT (*) AS repeat_customers
FROM (SELECT 
c.customer_unique_id,
COUNT(DISTINCT o.order_id) as total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(DISTINCT o.order_id)>1);



-----One-Time Customers

SELECT
COUNT (*) AS OneTime_customers
FROM (SELECT 
c.customer_unique_id,
COUNT(DISTINCT o.order_id) as total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(DISTINCT o.order_id)=1);



-----Repeat Purchase Rate

WITH customer_orders AS
(
    SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)

SELECT
ROUND(100.0 * COUNT(CASE WHEN total_orders > 1 THEN 1 END)/COUNT(*),2) AS repeat_purchase_rate
FROM customer_orders;

-----

SELECT
ROUND(100.0 * COUNT(CASE WHEN total_orders > 1 THEN 1 END)/COUNT(*),2) AS repeat_purchase_rate
FROM (
    SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
);



-----Average Delivery Days

SELECT
ROUND(
AVG(
EXTRACT(
DAY FROM
(order_delivered_customer_date -
 order_purchase_timestamp)
)
)
,2) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-----Review Score Distribution

SELECT
review_score,
COUNT(*) as reviews
FROM order_reviews
GROUP BY review_score
ORDER BY reviews DESC;



-----Delivery Time vs Review Score

SELECT 
r.review_score,
ROUND(AVG(EXTRACT(DAY FROM (order_delivered_customer_date-order_purchase_timestamp))),2)
as average_delivery_days
FROM orders o
JOIN order_reviews r
ON o.order_id = r.order_id
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score DESC;
