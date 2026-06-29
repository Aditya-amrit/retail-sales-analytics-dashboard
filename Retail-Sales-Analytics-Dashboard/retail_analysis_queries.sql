CREATE DATABASE retail_analytics;
use retail_analytics;
show tables;
SHOW TABLES;
select * 
from `sample - superstore` 
limit 5;
select count(*) 
as total_sales 
from `sample - superstore`;
select round(sum(sales),2)
as total_revenue 
from `sample - superstore`;
select round(avg(sales),2)
as avg_order_value
from `sample - superstore`;
select count(distinct`Customer Name`)
as unique_customers
from `sample - superstore`;
select count(*)
as south_orders from `sample - superstore`
where Region = 'South';
select count(*) 
as loss_order from `sample - superstore`
where Region = 'South'
and Profit < 0;
SELECT Region,
       ROUND(SUM(`Sales`),2) AS Sales_per_region
FROM `sample - superstore`
GROUP BY Region;
select Region,
	round(sum(`Sales`),2) as revenue
from `sample - superstore`
group by Region
order by revenue desc;
SELECT `Product Name`,
    ROUND(SUM(`Sales`),2) AS revenue
FROM `sample - superstore`
GROUP BY `Product Name`
ORDER BY revenue DESC
LIMIT 5;
select `Product Name`,
	round(sum(`Sales`),2) as revenue
from `sample - superstore`
group by `Product Name`
having sum(`Sales`) < 15000
order by revenue desc; 
select Sales,
case
	when Sales > 500 then 'High'
    when Sales > 100 and Sales< 500 then 'medium'
    else 'low'
end as order_type
from `sample - superstore`
limit 10;
SELECT ROUND(SUM(Profit), 2) AS total_profit
FROM `sample - superstore`;
SELECT 
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin
FROM `sample - superstore`;
SELECT COUNT(*) AS loss_orders
FROM `sample - superstore`
WHERE Profit < 0;