create database if not exists tiffin_service_db;
use tiffin_service_db;
create table customers(
customer_id int primary key,
customer_name varchar(255),
area varchar(255),
plan_type varchar(100)
);
describe customers;

create table orders(order_id int primary key,
customer_id int,
order_date date,
meal_type varchar(255),
amount_inr int,
foreign key (customer_id) references customers(customer_id)
);
describe orders;

INSERT INTO customers (customer_id, customer_name, area, plan_type) VALUES
(1, 'Aarav Patel', 'Maninagar', 'Monthly'),
(2, 'Priya Shah', 'Navrangpura', 'Weekly'),
(3, 'Rohan Desai', 'Satellite', 'Daily'),
(4, 'Neha Mehta', 'Vastrapur', 'Monthly'),
(5, 'Karan Joshi', 'Bopal', 'Weekly'),
(6, 'Sneha Trivedi', 'Gota', 'Monthly'),
(7, 'Vikram Rana', 'Paldi', 'Daily'),
(8, 'Ananya Dave', 'Thaltej', 'Weekly');

INSERT INTO orders (order_id, customer_id, order_date, meal_type, amount_inr) VALUES
(101, 1, '2026-10-01', 'Lunch', 120),
(102, 1, '2026-10-02', 'Dinner', 130),
(103, 1, '2026-10-03', 'Lunch', 120),
(104, 1, '2026-10-04', 'Dinner', 150),
(105, 2, '2026-10-01', 'Lunch', 90),
(106, 2, '2026-10-02', 'Lunch', 90),
(107, 2, '2026-10-03', 'Dinner', 110),
(108, 3, '2026-10-01', 'Dinner', 160),
(109, 3, '2026-10-02', 'Lunch', 140),
(110, 3, '2026-10-04', 'Dinner', 180),
(111, 3, '2026-10-05', 'Lunch', 120),
(112, 4, '2026-10-01', 'Breakfast', 60),
(113, 4, '2026-10-02', 'Lunch', 110),
(114, 4, '2026-10-03', 'Dinner', 130),
(115, 5, '2026-10-01', 'Lunch', 100),
(116, 5, '2026-10-02', 'Dinner', 120),
(117, 5, '2026-10-03', 'Lunch', 100),
(118, 6, '2026-10-01', 'Dinner', 170),
(119, 6, '2026-10-02', 'Lunch', 150),
(120, 6, '2026-10-03', 'Breakfast', 75);

select * from customers;
select * from orders;

select c.customer_name,c.area,o.order_date,o.meal_type,o.amount_inr from customers c inner join orders o on c.customer_id = o.customer_id;

select c.customer_name,c.area from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null;

select c.customer_name,c.area from orders o right join customers c  on o.customer_id = c.customer_id where o.order_id is null;
 