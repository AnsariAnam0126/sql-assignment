/*
  Shop Name: Apna Kirana Store
  Purpose: Run selection and calculation queries on product and sales
  Date: 2026-12-02
*/
-- Business Question 1: What are all the items in our store along with their section and price in Rupees?

USE kirana_store_db;

USE kirana_store_db;

SELECT 
    product_name AS Item,
    category AS Section,
    unit_price_inr AS `Price (Rs)`
FROM product;

-- Business Question 2: What is the total stock value of each item and its new price after a 5% hike?

SELECT 
    product_name,
    unit_price_inr * stock_quantity AS stock_value_inr,
    unit_price_inr * 1.05 AS price_after_5pct_hike
FROM product;

# SELECT product_name, stock_quantity FROM product;

-- Business Question 3: What are all the recorded sales transactions to date?
SELECT * FROM sales;


