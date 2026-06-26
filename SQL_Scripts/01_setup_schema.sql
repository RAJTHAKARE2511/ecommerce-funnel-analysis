CREATE DATABASE toy_store_analysis;
USE toy_store_analysis;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'secure_file_priv';

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    created_at DATETIME,
    website_session_id INT,
    user_id INT,
    primary_product_id INT,
    items_purchased INT,
    price_usd DECIMAL(10,2),
    cogs_usd DECIMAL(10,2)
);

-- set dataset file path 
LOAD DATA LOCAL INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, created_at, website_session_id, user_id,
 primary_product_id, items_purchased, price_usd, cogs_usd);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    created_at DATETIME,
    order_id INT,
    product_id INT,
    is_primary_item TINYINT,
    price_usd DECIMAL(10,2),
    cogs_usd DECIMAL(10,2)
);

 
LOAD DATA lOCAL  INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/order_items.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_item_id, created_at, order_id, product_id,
 is_primary_item, price_usd, cogs_usd);


CREATE TABLE order_item_refunds (
    order_item_refund_id INT PRIMARY KEY,
    created_at DATETIME,
    order_item_id INT,
    order_id INT,
    refund_amount_usd DECIMAL(10,2)
);


LOAD DATA LOCAL INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/order_item_refunds.csv'
INTO TABLE order_item_refunds
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_item_refund_id, created_at, order_item_id,
 order_id, refund_amount_usd);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    created_at DATETIME,
    product_name VARCHAR(255)
);


LOAD DATA LOCAL INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, created_at, product_name);

CREATE TABLE website_sessions (
    website_session_id INT PRIMARY KEY,
    created_at DATETIME,
    user_id INT,
    is_repeat_session TINYINT,
    utm_source VARCHAR(100),
    utm_campaign VARCHAR(100),
    utm_content VARCHAR(255),
    device_type VARCHAR(50),
    http_referer VARCHAR(500)
);

LOAD DATA LOCAL INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/website_sessions.csv'
INTO TABLE website_sessions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(website_session_id, created_at, user_id,
 is_repeat_session, utm_source, utm_campaign,
 utm_content, device_type, http_referer);

CREATE TABLE website_pageviews (
    website_pageview_id INT PRIMARY KEY,
    created_at DATETIME,
    website_session_id INT,
    pageview_url VARCHAR(500)
);

LOAD DATA LOCAL INFILE '/Users/jayeshsunilthakare/Desktop/SQL/funnel-analysis/dataset/website_pageviews.csv'
INTO TABLE website_pageviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(website_pageview_id, created_at,
 website_session_id, pageview_url);



-- ------------------------------



SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_items
FROM order_items;

SELECT COUNT(*) AS total_refunds
FROM order_item_refunds;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_sessions
FROM website_sessions;

SELECT COUNT(*) AS total_pageviews
FROM website_pageviews;

SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM order_item_refunds;
SELECT * FROM products;
SELECT * FROM website_sessions;
SELECT * FROM website_pageviews;

-- CHECKING NULLS 
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN website_session_id IS NULL THEN 1 ELSE 0 END) AS null_session_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_user_id
FROM orders;

-- CHECKING DUPLICATES
SELECT
    order_id,
    COUNT(*) AS cnt
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

