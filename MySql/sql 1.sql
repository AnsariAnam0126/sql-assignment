create database kirana_store_db;
use kirana_store_db;
create table product(
product_id int primary key,
product_name varchar(255),
category varchar(100),
unit_price_inr DECIMAL(8,2),
stock_quantity int
);
insert into product(product_id,product_name,category,unit_price_inr,stock_quantity)values
    (101, 'Toor Dal (Arhar) 1kg',        'Pulses', 165.00, 15),
    (102, 'Moong Dal Yellow 1kg',        'Pulses', 135.00, 28),
    (103, 'Chana Dal 1kg',               'Pulses',  95.00, 12),
    (104, 'Basmati Rice Premium 5kg',    'Grains', 540.00, 10),
    (105, 'Sharbati Wheat Atta 5kg',     'Grains', 260.00, 35),
    (106, 'Poha Thick 1kg',              'Grains',  58.00, 40),
    (107, 'Sunflower Cooking Oil 1L',    'Oils',   145.00, 22),
    (108, 'Kachi Ghani Mustard Oil 1L',  'Oils',   175.00, 18),
    (109, 'Cold Pressed Groundnut Oil 5L','Oils',  650.00,  8),
    (110, 'Masala Potato Chips 100g',    'Snacks',  20.00, 60),
    (111, 'Aloo Bhujia Sev 400g',        'Snacks',  95.00, 30),
    (112, 'Roasted Salted Peanuts 200g', 'Snacks',  55.00, 25);
    select* from product;

use kirana_store_db;
create table sales(
sale_id int auto_increment primary key,
product_id int,
quantity int,
sale_date date
);
insert into sales(sale_id,product_id,quantity,sale_date)values
(1, 2, '2026-10-01'),
(4, 5, '2026-10-01'),
(5, 4, '2026-10-01'),
(2, 3, '2026-10-02'),
(3, 6, '2026-10-02'),
(8, 10, '2026-10-02'),
(9, 7, '2026-10-02'),
(6, 2, '2026-10-03'),
(7, 1, '2026-10-03'),
(12, 4, '2026-10-03'),
(10, 8, '2026-10-04'),
(11, 2, '2026-10-04'),
(5, 9, '2026-10-04'),
(1, 3, '2026-10-05'),
(4, 6, '2026-10-05');

SELECT * FROM sales;
