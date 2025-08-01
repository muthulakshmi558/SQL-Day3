-- Create the database
CREATE DATABASE online_marketplace;
USE online_marketplace;

-- Sellers table
CREATE TABLE sellers (
  seller_id INT PRIMARY KEY,
  seller_name VARCHAR(100),
  city VARCHAR(100)
);

-- Buyers table
CREATE TABLE buyers (
  buyer_id INT PRIMARY KEY,
  buyer_name VARCHAR(100),
  email VARCHAR(100)
);

-- Products table
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  price DECIMAL(10,2),
  seller_id INT,
  FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

-- Purchases table
CREATE TABLE purchases (
  purchase_id INT PRIMARY KEY,
  buyer_id INT,
  product_id INT,
  purchase_date DATE,
  quantity INT,
  FOREIGN KEY (buyer_id) REFERENCES buyers(buyer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT 
  s.seller_id,
  s.seller_name,
  SUM(p.price * pu.quantity) AS total_revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY s.seller_id, s.seller_name;

SELECT 
  p.product_id,
  p.product_name,
  SUM(pu.quantity) AS total_purchased
FROM products p
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_purchased DESC;

SELECT 
  s.seller_id,
  s.seller_name,
  SUM(p.price * pu.quantity) AS total_revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY s.seller_id, s.seller_name
HAVING total_revenue > 100000;

SELECT 
  s.seller_id,
  s.seller_name,
  p.product_id,
  p.product_name
FROM sellers s
LEFT JOIN products p ON s.seller_id = p.seller_id;

SELECT 
  s1.seller_name AS seller_1,
  s2.seller_name AS seller_2,
  s1.city
FROM sellers s1
JOIN sellers s2 ON s1.city = s2.city AND s1.seller_id < s2.seller_id;
