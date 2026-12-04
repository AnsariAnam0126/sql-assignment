use kirana_store_db;
select product_name,category,stock_quantity from product where stock_quantity <20;

select * from product where unit_price_inr >=150 ;

select * from product where (category="oils" or category="snacks") and unit_price_inr <=200;

select * from product where category="oils" or category= "snacks"  and unit_price_inr <=200;

select * from sales WHERE NOT sale_date = '2026-10-02'
  AND NOT quantity = 1;
  
  select * from sales where sale_date <> '2026-10-02' and quantity <> 1;