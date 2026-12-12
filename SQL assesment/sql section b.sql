create database if not exists food_delivery_assesment;
use food_delivery_assesment;
DROP TABLE IF EXISTS food_orders;

CREATE TABLE food_orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    restaurant_name VARCHAR(100) NOT NULL,
    item_ordered VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    price_per_item DECIMAL(10, 2) NOT NULL,
    order_date DATE NOT NULL,
    city VARCHAR(50) NOT NULL
);
desc food_orders;
INSERT INTO food_orders (customer_name, restaurant_name, item_ordered, quantity, price_per_item, order_date, city) VALUES
('Aarav Mehta', 'Spice Route', 'Paneer Tikka Masala', 2, 320.00, '2026-11-01', 'Mumbai'),
('Priya Sharma', 'Bombay Bites', 'Pav Bhaji Platter', 3, 180.00, '2026-11-02', 'Mumbai'),
('Rohan Verma', 'Royal Tandoor', 'Mutton Biryani Family Pack', 1, 750.00, '2026-11-03', 'Mumbai'),
('Sneha Patel', 'Green Bowl', 'Quinoa Salad', 2, 290.00, '2026-11-04', 'Ahmedabad'),
('Vikram Singh', 'Delhi Darbar', 'Butter Chicken', 2, 410.00, '2026-11-05', 'Delhi'),
('Ananya Iyer', 'Spice Route', 'Garlic Naan Basket', 4, 120.00, '2026-11-06', 'Mumbai'),
('Kabir Das', 'Surat Street Kitchen', 'Surti Locho Combo', 3, 150.00, '2026-11-07', 'Surat'),
('Meera Nair', 'Coastal Curry', 'Prawn Thali', 2, 550.00, '2026-11-08', 'Mumbai'),
('Devansh Joshi', 'Delhi Darbar', 'Dal Makhani', 2, 260.00, '2026-11-09', 'Delhi'),
('Neha Kapoor', 'Green Bowl', 'Avocado Toast', 2, 340.00, '2026-11-10', 'Ahmedabad');
select * from food_orders;

select * from food_orders where city='mumbai' order by price_per_item desc;
select distinct restaurant_name from food_orders;
SELECT order_id,customer_name,restaurant_name,item_ordered,quantity,price_per_item,(quantity * price_per_item) AS total_order_cost,city FROM food_orders
ORDER BY total_order_cost DESC
LIMIT 5;

-- task 2  sec b
DROP TABLE IF EXISTS delivery_orders;

CREATE TABLE delivery_orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    order_date DATE NOT NULL
);
desc delivery_orders;
INSERT INTO delivery_orders (restaurant_name, city, total_amount, order_status, order_date) VALUES
('Spice Route', 'Mumbai', 4200.00, 'Delivered', '2026-11-01'),
('Spice Route', 'Mumbai', 3800.00, 'Delivered', '2026-11-03'),
('Spice Route', 'Mumbai', 3500.00, 'Delivered', '2026-11-05'),
('Royal Tandoor', 'Delhi', 2800.00, 'Delivered', '2026-11-02'),
('Royal Tandoor', 'Delhi', 3100.00, 'Delivered', '2026-11-04'),
('Green Bowl', 'Ahmedabad', 1500.00, 'Delivered', '2026-11-02'),
('Green Bowl', 'Ahmedabad', 1800.00, 'Delivered', '2026-11-06'),
('Coastal Curry', 'Mumbai', 2600.00, 'Delivered', '2026-11-07'),
('Coastal Curry', 'Mumbai', 2900.00, 'Delivered', '2026-11-08'),
('Urban Wok', 'Pune', 1200.00, 'Cancelled', '2026-11-09'),
('Urban Wok', 'Pune', 2100.00, 'Delivered', '2026-11-10');
select * from delivery_orders;

SELECT restaurant_name,SUM(total_amount) AS total_revenue,COUNT(order_id) AS total_orders,ROUND(AVG(total_amount), 2) AS avg_order_value
FROM delivery_orders GROUP BY restaurant_name;

SELECT restaurant_name,SUM(total_amount) AS total_revenue,COUNT(order_id) AS total_orders,ROUND(AVG(total_amount), 2) AS avg_order_value
FROM delivery_orders GROUP BY restaurant_name HAVING SUM(total_amount) > 5000;

SELECT restaurant_name,SUM(total_amount) AS total_revenue,COUNT(order_id) AS total_orders,ROUND(AVG(total_amount), 2) AS avg_order_value,CASE 
WHEN SUM(total_amount) > 10000 THEN 'High Revenue' ELSE 'Moderate Revenue' END AS revenue_category FROM delivery_orders GROUP BY restaurant_name
HAVING SUM(total_amount) > 5000 ORDER BY total_revenue DESC;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS restaurants;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(15) NOT NULL
);
desc customers;
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    cuisine_type VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);
desc restaurants;
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);
desc orders;


INSERT INTO customers (name, city, phone) VALUES
('Aarav Mehta', 'Mumbai', '9820011111'),
('Sneha Patel', 'Ahmedabad', '9825022222'),
('Vikram Singh', 'Delhi', '9811033333'),
('Meera Nair', 'Mumbai', '9820044444'),
('Karan Malhotra', 'Pune', '9822055555'),
('Divya Menon', 'Surat', '9824066666');
select * from customers;
INSERT INTO restaurants (name, cuisine_type, city) VALUES
('Spice Route', 'North Indian', 'Mumbai'),
('Green Bowl', 'Healthy', 'Ahmedabad'),
('Delhi Darbar', 'Mughlai', 'Delhi'),
('Coastal Curry', 'Seafood', 'Mumbai'),
('Pune Bistro', 'Continental', 'Pune'),
('Surti Thali', 'Gujarati', 'Surat');
select * from restaurants;
-- Insert 6 orders (Notice Customer 3 orders from a Mumbai restaurant while living in Delhi)
INSERT INTO orders (customer_id, restaurant_id, amount, order_date) VALUES
(1, 1, 850.00, '2026-11-01'),
(2, 2, 620.00, '2026-11-02'),
(3, 1, 940.00, '2026-11-03'),
(4, 4, 1100.00, '2026-11-04'),
(1, 4, 780.00, '2026-11-05'),
(3, 3, 1250.00, '2026-11-06');
desc orders;
select * from orders;
-- task 3.1 sec b
SELECT o.order_id,c.name AS customer_name,r.name AS restaurant_name,o.amount,o.order_date FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id;

-- task 3.2 sec b
SELECT c.customer_id,c.name AS customer_name,c.city AS customer_city,o.order_id,r.name AS restaurant_name,o.amount,o.order_date FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id;

-- task 3.3 section b
SELECT o.order_id,c.name AS customer_name,c.city AS shared_city,r.name AS restaurant_name,o.amount FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE c.city = r.city;

-- task 4 sec b
CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(100) NOT NULL,
    restaurant_name VARCHAR(100) NOT NULL,
    delivery_time_mins INT NOT NULL,
    order_date DATE NOT NULL
);
desc deliveries;
INSERT INTO deliveries (agent_name, restaurant_name, delivery_time_mins, order_date) VALUES
('Rajesh Kumar', 'Royal Tandoor', 22, '2026-11-01'),
('Rajesh Kumar', 'Pasta Street', 24, '2026-11-02'),
('Rajesh Kumar', 'Urban Wok', 20, '2026-11-03'),
('Suresh Patel', 'Spice Route', 35, '2026-11-01'),
('Suresh Patel', 'Royal Tandoor', 38, '2026-11-02'),
('Amit Singh', 'Urban Wok', 25, '2026-11-03'),
('Amit Singh', 'Green Bowl', 27, '2026-11-04'),
('Amit Singh', 'Pasta Street', 26, '2026-11-05'),
('Manish Tiwari', 'Spice Route', 42, '2026-11-04'),
('Manish Tiwari', 'Green Bowl', 40, '2026-11-05');
select * from deliveries;
-- task 4.1 sec b
WITH agent_stats AS (SELECT agent_name,COUNT(delivery_id) AS total_deliveries,ROUND(AVG(delivery_time_mins), 2) AS avg_delivery_time FROM deliveries GROUP BY agent_name)
SELECT * FROM agent_stats;

-- task 4.2 sec b
WITH agent_stats AS (SELECT agent_name,COUNT(delivery_id) AS total_deliveries,ROUND(AVG(delivery_time_mins), 2) AS avg_delivery_time FROM deliveries GROUP BY agent_name)
SELECT agent_name,total_deliveries,avg_delivery_time,RANK() OVER (ORDER BY avg_delivery_time ASC) AS speed_rank FROM agent_stats;

-- task 4.3 sec b
WITH agent_stats AS (SELECT agent_name,COUNT(delivery_id) AS total_deliveries,ROUND(AVG(delivery_time_mins), 2) AS avg_delivery_time FROM deliveries GROUP BY agent_name)
SELECT agent_name,total_deliveries,avg_delivery_time,(SELECT ROUND(AVG(delivery_time_mins), 2) FROM deliveries) AS platform_avg_time,
    RANK() OVER (ORDER BY avg_delivery_time ASC) AS speed_rank,
    CASE WHEN avg_delivery_time <= (SELECT AVG(delivery_time_mins) FROM deliveries) THEN 'On Track' ELSE 'Needs Improvement' 
END AS performance_status 
    FROM agent_stats;



