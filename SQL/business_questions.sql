-- Q1. What is the monthly trend of delivered sales and order volume?
select year(order_date) as year, 
month(order_date) as month,
count(order_id) as delivered_orders,
round(sum(order_total_inr),2) as delivered_sale
from orders
where order_status = 'delivered'
group by year, month 
order by year, month;

-- Q2. Which months and years generate the highest delivered sales value?
with monthly_sales as (select year(order_date) as order_year,
                       month(order_date) as order_month,
                       round(sum(order_total_inr),2) as total_sales
                       from orders
                       where order_status = 'delivered'
                       group by order_year, order_month),
sales_rank as (select order_year,
               order_month,
               total_sales,
               rank() over (order by total_Sales desc) as sales_rank
               from monthly_sales)
select * from sales_rank
order by sales_rank;

-- Q3. Month-over-month growth rate in delivered sales
with monthly_Sales as (select year(order_date) as order_year,
					   month(order_date) as order_month,
                       round(sum(order_total_inr),2) as total_sales
                       from orders
                       where order_status = 'delivered'
                       group by order_year, order_month),

sale_with_previous_month as (select order_year,
                             order_month,
							 total_sales,
                             lag(total_sales) over (order by order_year, order_month) as previous_month_sale
							 from monthly_sales)
select order_year,
       order_month,
	   total_sales,
	   previous_month_sale,
       round((total_sales - previous_month_sale)*100/ nullif(previous_month_sale,0),2)
       as growth_rate
       from sale_with_previous_month
       order by order_year, order_month;
       
-- Q4. What are the top 10 products by sales value?
select
    p.product_id,
    p.product_name,
    sum(oi.quantity) as total_quantity_sold,
    round(sum(oi.line_total_inr), 2) as total_sales
from products p
inner join order_items oi
    on p.product_id = oi.product_id
inner join orders o
    on oi.order_id = o.order_id
where o.order_status = 'delivered'
group by p.product_id, p.product_name
order by total_sales desc
limit 10;
            
-- Q5. Which product categories generate the highest revenue, gross profit and profit margin percentage?
select p.category,
round(sum(oi.line_total_inr),2) as total_revenue,
round(sum((oi.unit_price_inr - p.unit_cost_inr)*oi.quantity),2) as total_gross_profit,
round(sum( (oi.unit_price_inr - p.unit_cost_inr)*oi.quantity)*100/ nullif(sum(oi.line_total_inr),0),2) as profit_margin_prct
from products p 
inner join order_items oi
on p.product_id = oi.product_id
inner join orders o 
on oi.order_id = o.order_id
where order_status = 'delivered'
group by p.category
order by total_revenue;

-- Q6. Which products have high sales but low gross profit margins?
select p.product_name, p.product_id,
round(sum(oi.line_total_inr),2) as total_sales,
round(sum((oi.unit_price_inr - p.unit_cost_inr)* oi.quantity)*100/ nullif(sum(oi.line_total_inr),0),2) as profit_margin_prct
from products p
inner join order_items oi  
on p.product_id = oi.product_id
inner join orders o 
on oi.order_id = o.order_id
where o.order_status = 'delivered'
group by p.product_id, p.product_name
having total_Sales >= 10000 and
profit_margin_prct <= 10
order by total_sales desc,
profit_margin_prct asc;

-- Q7. Who are the top 10 customers by delivered sales value?
select c.customer_id, c.name,
round(sum(o.order_total_inr),2) as total_sale_value
from customers c 
inner join orders o 
on c.customer_id = o.customer_id
where o.order_status = 'delivered'
group by c.customer_id, c.name
order by total_sale_value desc
limit 10;

-- Q8. What percentage of customers are repeat customers?
select count(*) as total_customer,
sum(case when order_count > 1 then 1 else 0 end) as repeat_customer,
round(sum(case when order_count > 1 then 1 else 0 end)*100/ nullif(count(*),0),2) as repeat_customer_prct
from (select customer_id,
	  count(order_id) as order_count
      from orders
      group by customer_id)
as customer_order;

-- Q9. What percentage of delivered sales comes from repeat customers?
with repeat_customers as (select customer_id
                          from orders
                          group by customer_id
                          having count(order_id) > 1)
select round(sum(order_total_inr),2) as total_delivered_sale,
round(sum(case when customer_id in (select customer_id
									from repeat_customers) then order_total_inr else 0 end
                                    ),2) as repeat_customer_sales,
round(sum(case when customer_id in (select customer_id
                                    from repeat_customers) then order_total_inr else 0 end
                                    )*100.0 / nullif(sum(order_total_inr),0),2) as repeat_customer_Sale_prct
from orders
where order_status = 'delivered';
      
-- Q10. What is the overall return rate, and how does it vary by product category?
select p.category, count(distinct o.order_id) as total_orders,
round(count(distinct case when o.order_status = 'returned' then o.order_id end),2) as returned_orders,
round(count(distinct case when o.order_status = 'returned' then o.order_id end)*100 / nullif(count(distinct o.order_id),0),2) as return_rate
from orders o 
inner join order_items oi
on o.order_id = oi.order_id
inner join products p
on oi.product_id = p.product_id
group by p.category
order by return_rate desc;

-- Q11. Which products have the highest return rates? 
select p.product_id,p.product_name,
count(distinct o.order_id) as total_orders,
round(count(distinct case when o.order_status = 'returned' then o.order_id end),2) as returned_orders,
round(count(distinct case when o.order_status = 'returned' then o.order_id end)*100 / nullif(count(distinct o.order_id),0),2) as return_rate
from orders o 
inner join order_items oi
on o.order_id = oi.order_id
inner join products p
on oi.product_id = p.product_id
group by p.product_id, p.product_name
order by return_rate desc;
                  
-- Q12. Which return reasons contribute the most to total refund value?
select refund_reason,
sum(refund_amount_inr) as total_refund_amount
from refunds
group by refund_reason
order by total_refund_amount desc;

-- Q13 Which payment methods have the highest payment failure rates?
select payment_method,
count(distinct payment_id) as total_payments,
count(distinct case  when payment_status = 'failed' then payment_id end) as failed_payments,
round(count(distinct case when payment_status = 'failed' then payment_id end)*100 / nullif(count(distinct payment_id),0),2) as failure_rate
from payments
group by payment_method
order by failure_rate desc;

-- Q14. Which states have the highest late-delivery rates?
select ship_state, count(distinct order_id) as total_orders,
round(count(distinct case when expected_delivery_date < delivery_date then order_id end),2) as late_delivered,
round(count(distinct case when expected_delivery_date < delivery_date then order_id end)*100/ nullif(count(distinct order_id),0),2)
as late_delivery_rate
from orders
where order_status = 'delivered'
group by ship_state
order by late_delivery_rate desc ;

-- Q15. Do late-delivered orders have a higher return rate than on-time delivered orders?
SELECT
    CASE
        WHEN delivery_date > expected_delivery_date
            THEN 'Late'
        ELSE 'On-time'
    END AS delivery_status,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Returned'
        THEN order_id
    END) AS returned_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'Returned'
            THEN order_id
        END) * 100.0
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS return_rate_percentage

FROM orders

WHERE order_status IN ('Delivered', 'Returned')
  AND delivery_date IS NOT NULL
  AND expected_delivery_date IS NOT NULL

GROUP BY delivery_status

ORDER BY return_rate_percentage DESC;

