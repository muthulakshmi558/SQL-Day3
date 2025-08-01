-- Create and use the database
CREATE DATABASE food_delivery;
USE food_delivery;

-- Restaurants Table
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    location VARCHAR(100)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    delivery_agent_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Delivery Agents Table
CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(100),
    phone VARCHAR(20)
);

-- Restaurants
INSERT INTO restaurants (restaurant_name, location) VALUES
('Pizza Palace', 'Chennai'),
('Burger Town', 'Chennai'),
('Sushi Express', 'Mumbai'),
('Tandoori Nights', 'Delhi');

-- Delivery Agents
INSERT INTO delivery_agents (agent_name, phone) VALUES
('Ravi Kumar', '9876543210'),
('Anjali Mehta', '9876543211'),
('Farhan Sheikh', '9876543212');

-- Orders
INSERT INTO orders (restaurant_id, delivery_agent_id, order_date, total_amount) VALUES
(1, 1, '2025-07-28', 1200.00),
(2, 2, '2025-07-28', 1500.00),
(1, 1, '2025-07-29', 2000.00),
(3, 3, '2025-07-30', 3000.00),
(4, 2, '2025-07-30', 2200.00),
(1, 1, '2025-08-01', 2700.00),
(2, 2, '2025-08-01', 1800.00);

-- Order Items
INSERT INTO order_items (order_id, item_name, quantity, price) VALUES
(1, 'Margherita Pizza', 1, 1200.00),
(2, 'Double Cheeseburger', 2, 750.00),
(3, 'Pepperoni Pizza', 2, 1000.00),
(4, 'Sushi Combo', 3, 1000.00),
(5, 'Tandoori Chicken', 2, 1100.00),
(6, 'Farmhouse Pizza', 2, 1350.00),
(7, 'Veg Burger', 3, 600.00);

-- 1. Total orders per restaurant
SELECT 
    r.restaurant_id,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM restaurants r
LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name;

-- 2. Sum of order values per delivery agent
SELECT 
    d.agent_id,
    d.agent_name,
    SUM(o.total_amount) AS total_collected
FROM delivery_agents d
LEFT JOIN orders o ON d.agent_id = o.delivery_agent_id
GROUP BY d.agent_id, d.agent_name;

-- 3. Restaurants with revenue > ₹50,000
SELECT 
    r.restaurant_id,
    r.restaurant_name,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
HAVING SUM(o.total_amount) > 50000;

-- 4. INNER JOIN: restaurants ↔ orders
SELECT 
    r.restaurant_name,
    o.order_id,
    o.total_amount
FROM restaurants r
INNER JOIN orders o ON r.restaurant_id = o.restaurant_id;

-- 5. LEFT JOIN: delivery agents ↔ orders
SELECT 
    d.agent_name,
    o.order_id,
    o.total_amount
FROM delivery_agents d
LEFT JOIN orders o ON d.agent_id = o.delivery_agent_id;

-- 6. SELF JOIN to find restaurants in the same location
SELECT 
    r1.restaurant_name AS restaurant_1,
    r2.restaurant_name AS restaurant_2,
    r1.location
FROM restaurants r1
JOIN restaurants r2 
    ON r1.location = r2.location 
    AND r1.restaurant_id < r2.restaurant_id;
