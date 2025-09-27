create database project2;
use project2;
select * from superstore;

-- What are the column name
show columns from superstore;

-- Retrieve all the records of superstore dataset
select * from superstore;

-- Number of rows
select count(*) from superstore;

-- Get the unique ship  mode >> similar to unique value in pandas
show columns from superstore;

select distinct 'Ship Mode' from superstore;

-- count how many orders where placed
select count(distinct'order ID') from superstore;

-- show total sales per category
select category, sum(sales) as total_sales
from superstore
group by category;

-- List all customers from california
select distinct 'customer Name' from superstore where state ='california';

-- Find the total no of unique customers
select count(distinct'customer id') as unique_customers from superstore;

-- what is the total profit for the 'chair' sub-category

select sum(profit) as total_profit from superstore where 'sub-category' = 'chairs';

-- show top 5 products by sales.
select 'product Name', sum(sales) as total_sales
from superstore
group by 'product Name'
order by total_sales desc
limit 5;

-- Find the earliest and latest order date
select Min(str_to_date('order date', '%m-%d-%y')) as earliest,
       Max(str_to_date('order date', '%m-%d-%y')) as latest
 from superstore;
 
 select
	min('order date') as earliest_order_date,
    Max('order date') as latest_order_date from superstore;
  
 -- Average discount per reigon
 select region, avg(discount) as avg_discount from superstore
 group by region;
 
 -- state with highest total sales
 select state, sum(sales) as total_sales
 from superstore
 group by state
 order by total_sales desc 
 limit 1;
 
 -- Total quantity of products sold per sub-category
 
select 'sub-categroy', sum(quantity) as total_quantity
from superstore
group by 'sub-category';
 -- Number of orders shipped using 'second class'
 select count(*) as number_of_orders
 from superstore
 where 'ship mode'  = 'second class';
 
 -- List customers with more than 2 order
 select 'customer id', 'customer name', count(distinct 'order id') as orders from superstore
 group by 'customer id', 'customer name'
 having orders > 2;
 
 -- Top three sub categories by profit in each category
 select * 
 from (
 select category, 'sub-category',sum(profit) as total_profits,
 rank() over (partition by category order by sum(profit)desc) as rk 
 from superstore
 group by category, 'sub-category') 
 as ranked_subs
 where rk <= 3;
 
-- Find orders with negative profit
select 'order id', 'product name', profit
from superstore
where profit < 0;

-- cities where more than 10000 of sales happened
select city, sum(sales) as city_sales
from superstore 
group by city
having city_sales > 10000;

-- Find the products with zero profit but non zero sales 
select 'product name',  sales, profit 
from  superstore 
where profit = 0 and sales >0;

-- sub-categories where discount was always 0.
select 'sub-category'
from superstore 
group by 'sub-category'
having max(discount)=0;

-- Rank customers by profit in each region
select * from (
   select region, 'customer name', sum(profit) as total_profit,
   rank() over (partition by region order by sum(profit)desc) as rk
   from superstore
   group by region, 'customer name'
   ) as region_customers;
   

   











