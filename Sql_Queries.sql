-- Select database
use ecommerce_analysis;
SHOW TABLES;

-- Question 1: What is the overall sales performance?
-- - How many orders were placed?
-- - How many orders were delivered?
-- - What is the total revenue?
-- - What is the average order value (AOV)?


select count(*) as total_orders,
sum(case
    when order_status = 'delivered' then 1 else 0
    end) as delivered_orders,
sum(case
    when order_status = 'cancelled' then 1 else 0
    end) as cancelled_orders,
sum(case
    when order_Status = 'returned' then 1 else 0
    end) as returned_orders,
round(sum(order_total_inr),2) as total_order_value,
round(avg(order_total_inr),2) as average_order_value

from orders;

-- OVERALL SALES AND ORDER PERFORMANCE
-- Q1. What is the total number of orders placed ?
select count(*) as total_orders
from orders;

-- Q2 what is the distribution of orders across different order status
select order_Status, count(*) as total_orders
from orders
group by order_status
order by total_orders desc;

-- Q3 what is the total order value and average order value (AOV)?
select round(sum(order_total_inr),2) as total_order_value,
round(avg(order_total_inr),2) as average_order_value
from orders;

-- Q4 what is the total value of orders delivered ?
select round(sum(order_total_inr),2) as total_delivered_order_value
from orders
where order_status = 'delivered';

-- Q5 what is the monthly order volume and monthly sales trend ?
select year(order_date) as order_year,
month(order_date) as order_month,
count(*) as total_orders,
round(sum(order_total_inr),2) as total_order_value
from orders
group by year(order_date), month(order_Date)
order by order_year, order_month;

-- Q6 which month and year recorded highest order value ?
select year(order_date) as order_year,
month(order_date) as order_month,
round(sum(order_total_inr),2) as total_order_value
from orders
group by year(order_date), month(order_Date)
order by total_order_value desc
limit 1 ;

-- Q7 What percentage of orders were deliverd, cancelled and returned ?
select order_status, count(*) as total_orders,
round(count(*) *100 / (select count(*) from orders),2) as order_percentage
from orders
where order_status in ( 'delivered', 'cancelled','returned')
group by order_status;


-- Product analysis
-- Q8 which are the top 10 best-selling products based on quantity sold ?
select p.product_id, p.product_name, sum(i.quantity) as quantity_sold
from products p 
inner join order_items i 
on p.product_id = i.product_id
group by p.product_id, p.product_name
order by quantity_sold desc
limit 10 ;

-- Q9 Which are the top 10 products based on total sales value ?
select p.product_id, p.product_name, round(sum(i.line_total_inr),2) as total_Sales_value
from products p 
inner join order_items i 
on p.product_id = i.product_id
group by p.product_id, p.product_name
order by total_sales_value desc
limit 10 ;

-- Q10 Which product categories generates highest revenue ?
select p.category, round(sum(i.line_total_inr),2) as category_revenue
from products p 
inner join order_items i 
on p.product_id = i.product_id
group by p.category
order by category_revenue desc;

-- Q11 Which product categories have the highest number of orders?
select p.category, count(distinct i.order_id) as num_orders
from products p 
inner join order_items i 
on p.product_id = i.product_id
group by p.category
order by num_orders desc;

-- Q12 What is the average selling price of products in each category?
select p.category, round(avg(i.unit_price_inr),2) as avg_sell_price
from products p 
inner join order_items i 
on p.product_id = i.product_id
group by p.category;

-- Q13 Which products have the highest discount percentages?
select p.product_id, p.product_name , max(i.discount_pct) as high_discount_prc
from products p 
inner join order_items i 
on p.product_id = i.product_id 
group by p.product_id, p.product_name
order by high_discount_prc desc
limit 10;

-- Q14 Which products generate the highest profit based on unit cost and selling price?
select p.product_id, p.product_name, sum((i.unit_price_inr - p.unit_cost_inr)* i.quantity) as profit
from products p 
inner join order_items i 
on p.product_id = i.product_id 
group by p.product_id, p.product_name
order by profit desc
limit 10 ;


-- Customer analysis
-- Q15 Who are the top 10 customers based on total order value?
select c.customer_id, c.name , round(sum(o.order_total_inr),2) as total_order_value
from customers c
inner join orders o
on c.customer_id = o.customer_id
where o.order_status = 'delivered'
group by c.customer_id, c.name
order by total_order_value desc
limit 10;

-- Q16 Number of unique customers who placed orders ?
select count(distinct customer_id) as unique_customer
from orders;

-- Q17. Which cities and states generate the highest order value?
select ship_state, ship_city , round(sum(order_total_inr),2) highest_order_value
from orders
where order_status = 'delivered'
group by ship_state, ship_city
order by highest_order_value desc
limit 10;

-- Q18. Find customers who have placed more than one order.
select customer_id , count(order_id) as num_orders
from orders
group by customer_id
having num_orders > 1
order by num_orders desc;

-- Q19. Calculate the average number of orders per customer.
select  round(count(order_id)/count(distinct customer_id),2) order_per_cust
from orders;

-- Q20. Find customers who have never placed an order.
select c.customer_id, c.name 
from customers c
left join orders o 
on c.customer_id = o.customer_id 
where o.customer_id is null ;

-- Q21. Which month had the highest number of new customer signups?
select year(signup_date) as year,
month(signup_date) as month_name,
count(distinct customer_id) as num_of_customer
from customers 
group by  year, month_name
order by num_of_customer desc
limit 1;

-- Payment analysis
-- Q22. What is the distribution of payment methods?
select payment_method, count(payment_id) as num_of_payments
from payments
group by payment_method
order by num_of_payments desc ;

-- Q23. How many successful, failed, and refunded payments are there?
select payment_status, count(payment_id) as num_of_payments
from payments
group by payment_status
order by num_of_payments desc;

-- Q24. What is the total payment amount by payment method?
select payment_method, round(sum(amount_inr),2) as total_payments_amount
from payments
group by payment_method
order by total_payments_amount desc ;

-- Q25. Which payment methods have the highest payment failure rate?
select payment_method, 
round(sum(case when
          payment_status = 'failed'
          then 1 else 0 end)/ count(payment_id) *100,2) 
          as failure_rate
          from payments
          group by payment_method
          order by failure_rate desc;
      
	
-- Returns and refunds
-- Q26. What is the number and percentage of returned orders?
select count( case when order_status = 'returned' then order_id end) as num_of_returned_order,
round(count(case when order_status = 'returned' then order_id end )*100 / count(order_id),2) as prct_order_returned
from orders;
          
-- Q27. What are the most common reasons for returns?
select refund_reason, count(refund_id) total_refund
from refunds
group by refund_reason
order by total_refund desc;

-- Q28. Which product categories have the highest number of returned orders?
select p.category, count(distinct o.order_id) as returned_order
from products p 
inner join order_items oi
on p.product_id = oi.product_id
inner join orders o 
on oi.order_id = o.order_id
where o.order_status = 'returned'
group by p.category
order by returned_order desc;

-- Q29. What is the total refund amount by month?
select year(refund_date) as year,
month(refund_date ) as month,
sum(refund_amount_inr) as total_refund_amount
from refunds
group by year, month 
order by year,month;

-- Q30. Which states have the highest refund amounts?
select o.ship_state ,sum(r.refund_amount_inr) as total_refund
from orders o
inner join refunds r 
on o.order_id = r.order_id
group by o.ship_state
order by total_refund desc;

