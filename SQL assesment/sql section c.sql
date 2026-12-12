CREATE DATABASE IF NOT EXISTS food_delivery_capstone;
USE food_delivery_capstone;

DROP VIEW IF EXISTS vw_daily_order_summary;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS delivery_agents;
DROP TABLE IF EXISTS restaurants;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    cuisine VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    rating DECIMAL(2, 1) NOT NULL
);

CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    vehicle_type VARCHAR(30) NOT NULL,
    active_status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    agent_id INT NOT NULL,
    order_amount DECIMAL(10, 2) NOT NULL,
    delivery_mins INT NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

INSERT INTO customers (full_name, email, city, signup_date) VALUES
('Aarav Patel', 'aarav@example.com', 'Ahmedabad', '2026-01-15'),
('Diya Sharma', 'diya@example.com', 'Mumbai', '2026-02-10'),
('Rohan Joshi', 'rohan@example.com', 'Surat', '2026-02-18'),
('Ananya Verma', 'ananya@example.com', 'Ahmedabad', '2026-03-05'),
('Vikram Desai', 'vikram@example.com', 'Mumbai', '2026-03-22'),
('Sneha Nair', 'sneha@example.com', 'Bengaluru', '2026-04-11'),
('Kabir Mehta', 'kabir@example.com', 'Surat', '2026-05-01'),
('Meera Iyer', 'meera@example.com', 'Bengaluru', '2026-06-14'),
('Aditya Shah', 'aditya@example.com', 'Ahmedabad', '2026-07-09'),
('Kavya Rao', 'kavya@example.com', 'Mumbai', '2026-08-20');

INSERT INTO restaurants (restaurant_name, cuisine, city, rating) VALUES
('Manek Chowk Express', 'Street Food', 'Ahmedabad', 4.6),
('Sabarmati Spice', 'North Indian', 'Ahmedabad', 4.4),
('Marine Drive Bistro', 'Continental', 'Mumbai', 4.8),
('Juhu Tadka', 'Mughlai', 'Mumbai', 4.3),
('Tapi Tandoor', 'Punjabi', 'Surat', 4.5),
('Diamond City Diner', 'Gujarati', 'Surat', 4.7),
('Indiranagar Wok', 'Asian', 'Bengaluru', 4.6),
('Koramangala Kitchen', 'South Indian', 'Bengaluru', 4.5),
('Heritage Thali', 'Gujarati', 'Ahmedabad', 4.9),
('Colaba Cafe', 'Italian', 'Mumbai', 4.2);

INSERT INTO delivery_agents (agent_name, city, vehicle_type, active_status) VALUES
('Ramesh Solanki', 'Ahmedabad', 'Bike', 'Active'),
('Suresh Yadav', 'Ahmedabad', 'EV Scooter', 'Active'),
('Mahesh Chavan', 'Mumbai', 'Bike', 'Active'),
('Ganesh Patil', 'Mumbai', 'Bike', 'Active'),
('Nilesh Gohil', 'Surat', 'EV Scooter', 'Active'),
('Hitesh Parmar', 'Surat', 'Bike', 'Active'),
('Karthik Gowda', 'Bengaluru', 'EV Scooter', 'Active'),
('Prashanth Shetty', 'Bengaluru', 'Bike', 'Active'),
('Deepak Rathod', 'Ahmedabad', 'Bicycle', 'Inactive'),
('Vinod Sawant', 'Mumbai', 'EV Scooter', 'Active');

INSERT INTO orders (customer_id, restaurant_id, agent_id, order_amount, delivery_mins, order_status, order_date) VALUES
(1, 1, 1, 1200.00, 24, 'Delivered', '2026-11-01'),
(1, 9, 2, 2400.00, 28, 'Delivered', '2026-11-05'),
(1, 2, 1, 2100.00, 22, 'Delivered', '2026-11-12'),
(2, 3, 3, 3200.00, 35, 'Delivered', '2026-11-02'),
(2, 4, 4, 2500.00, 30, 'Delivered', '2026-11-08'),
(3, 5, 5, 1800.00, 20, 'Delivered', '2026-11-03'),
(3, 6, 6, 1500.00, 25, 'Delivered', '2026-11-10'),
(4, 9, 2, 2900.00, 26, 'Delivered', '2026-11-04'),
(5, 3, 10, 4100.00, 32, 'Delivered', '2026-11-06'),
(6, 7, 7, 2200.00, 29, 'Delivered', '2026-11-07'),
(7, 6, 5, 1600.00, 21, 'Delivered', '2026-11-09'),
(8, 8, 8, 1950.00, 27, 'Delivered', '2026-11-11'),
(9, 1, 1, 850.00, 19, 'Delivered', '2026-11-13'),
(10, 10, 3, 1400.00, 40, 'Cancelled', '2026-11-14'),
(4, 1, 1, 1350.00, 21, 'Delivered', '2026-11-15'),
(9, 1, 2, 1100.00, 23, 'Delivered', '2026-11-16'),
(2, 3, 3, 2800.00, 31, 'Delivered', '2026-11-17'),
(5, 3, 10, 3400.00, 29, 'Delivered', CURDATE() - INTERVAL 1 DAY),
(2, 1, 1, 1450.00, 23, 'Delivered', CURDATE() - INTERVAL 3 DAY),
(4, 3, 3, 2750.00, 30, 'Delivered', CURDATE() - INTERVAL 2 DAY);
select * from customers;
select * from delivery_agents;
select * from orders;
select * from restaurants;

-- Query 1: Restaurant Revenue report
SELECT 
    r.restaurant_id,
    r.restaurant_name,
    r.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_revenue,
    ROUND(AVG(o.order_amount), 2) AS avg_order_value
FROM restaurants r
INNER JOIN orders o ON r.restaurant_id = o.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY r.restaurant_id, r.restaurant_name, r.city
HAVING COUNT(o.order_id) > 3
ORDER BY total_revenue DESC;

-- Query 2: Customer Segmentation 
SELECT 
    c.customer_id,
    c.full_name AS customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.order_amount), 0) AS total_spend,
    CASE 
        WHEN COALESCE(SUM(o.order_amount), 0) > 5000 THEN 'Platinum'
        WHEN COALESCE(SUM(o.order_amount), 0) BETWEEN 2000 AND 5000 THEN 'Gold'
        ELSE 'Standard'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id 
    AND o.order_status = 'Delivered'
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_spend DESC;

-- Query 3: Top 3 Performing Restaurants in Each City 
WITH restaurant_rev AS (
    SELECT 
        r.city,
        r.restaurant_name,
        r.cuisine,
        COUNT(o.order_id) AS total_orders,
        COALESCE(SUM(o.order_amount), 0) AS total_revenue
    FROM restaurants r
    LEFT JOIN orders o 
        ON r.restaurant_id = o.restaurant_id 
        AND o.order_status = 'Delivered'
    GROUP BY r.restaurant_id, r.city, r.restaurant_name, r.cuisine
),
ranked_restaurants AS (
    SELECT 
        city,
        restaurant_name,
        cuisine,
        total_orders,
        total_revenue,
        DENSE_RANK() OVER (PARTITION BY city ORDER BY total_revenue DESC) AS city_rank
    FROM restaurant_rev
)
SELECT 
    city,
    restaurant_name,
    cuisine,
    total_orders,
    total_revenue,
    city_rank
FROM ranked_restaurants
WHERE city_rank <= 3;

-- Query 4: Each Customer's Single Most Recent Order using ROW_NUMBER()
WITH recent_orders AS (
    SELECT 
        c.customer_id,
        c.full_name AS customer_name,
        o.order_id,
        r.restaurant_name,
        o.order_amount,
        o.order_date,
        o.order_status,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_id 
            ORDER BY o.order_date DESC, o.order_id DESC
        ) AS rn
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id
)
SELECT 
    customer_id,
    customer_name,
    order_id,
    restaurant_name,
    order_amount,
    order_date,
    order_status
FROM recent_orders
WHERE rn = 1
ORDER BY customer_id;

-- Query 5: Create View last 7 day order
CREATE OR REPLACE VIEW vw_daily_order_summary AS
SELECT 
    o.order_date,
    c.full_name AS customer_name,
    r.restaurant_name,
    da.agent_name,
    o.order_amount,
    o.delivery_mins AS delivery_time_mins
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id
INNER JOIN delivery_agents da ON o.agent_id = da.agent_id;

SELECT * 
FROM vw_daily_order_summary
WHERE order_date >= CURDATE() - INTERVAL 7 DAY
ORDER BY order_date DESC;
