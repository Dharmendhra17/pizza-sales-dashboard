select * from pizza_sales

--kpi's
--1.total revenue 
select sum(total_price)as total_revenue from pizza_sales
--2.avg order value 
select sum(total_price)/count(distinct order_id ) as order_avg_value from pizza_sales
--3. total pizza sold 
select sum(quantity) as pizza_sold from pizza_sales
--4.total orders placed 
select count(distinct order_id ) as tot_order from pizza_sales
--5.avg pizza per order 
select cast(cast(sum(quantity)as decimal(10,2))/
cast(count(distinct order_id)as decimal(10,2))as decimal(10,2)) from pizza_sales

--charts requirements 
--1. daily trends for total orders:
select datename(DW,order_date) as order_day,count(distinct order_id)as total_orders
from pizza_sales
group by datename(DW,order_date)
--2.monthly trends of total orders:
select datename(month,order_date)as month_name,count(distinct order_id)as total_orders
from pizza_sales
group by datename(month,order_date) 
order by total_orders desc 
--3. percentage of sales by pizza category 
select pizza_category,sum(total_price)*100/(select sum(total_price ) from pizza_sales) as pct
from pizza_sales
group by pizza_category
--4.percentage of sales by pizza size 
select pizza_size,cast(sum(total_price)*100/
(select sum(total_price ) from pizza_sales )as decimal(10,2)) as pct
from pizza_sales
group by pizza_size
order by pct desc
--5.top5 best seller by revenue ,total quantity and total orders 
select top 5 pizza_name,sum(total_price) as tot_revenue from pizza_sales
group by pizza_name
order by tot_revenue desc
--6.bottom 5 best seller by revenue ,total quantity and total orders
select top 5 pizza_name,sum(total_price) as tot_revenue from pizza_sales
group by pizza_name
order by tot_revenue asc