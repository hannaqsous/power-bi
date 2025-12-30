create database project

select * from Customers
select * from Products
select * from transactions
select * from Stores
-------------------------------------------------------
1

select customer_id, Revenue from transactions

-------------------------------------------------------

2

select P.product_name, SUM (T.quantity) as total_quantity_sold
from transactions T left join Products P on T.product_id = P.product_id
group by P.product_name
having SUM (T.quantity) > 100

-------------------------------------------------------

3

select store_id, sum (Revenue) as total_revenue, sum (quantity) as total_quantity_sold from transactions
group by store_id 
order by total_revenue 

-------------------------------------------------------

4

select top 5 P.product_name, SUM (T.revenue) as total_revenue
from transactions T left join Products P on T.product_id = P.product_id
group by P.product_name
order by total_revenue desc

-------------------------------------------------------

5

select t.customer_id, c.first_name, c.last_name, avg(t.Revenue) as avg_transaction_value
from transactions t left join customers c on t.customer_id = c.customer_id
group by t.customer_id, c.first_name, c.last_name

------------------------------------------------------

6

select top 1 s.store_name, sum(t.Revenue) as total_revenue
from transactions t left join Stores s on t.store_id = s.store_id
group by s.store_name
order by total_revenue desc

-------------------------------------------------------

7

select customer_id, sum (Revenue) as total_spent from transactions
group by customer_id
having sum (Revenue) > 1000

------------------------------------------------------

8

select P.product_id, P.product_name, COALESCE(sum(T.quantity), 0) as quantity_sold
from transactions T right join Products P on T.product_id = P.product_id
group by P.product_name, P.product_id
order by quantity_sold

------------------------------------------------------

9

select p.product_id, p.product_name, sum(t.revenue) as  total_revenue_last_3_months
from transactions t left join Products p on t.product_id = p.product_id 
where t.transaction_date >= dateadd(month, -3, transaction_date)
group by p.product_id, p.product_name
order by total_revenue_last_3_months desc




-------------------------------------------------------

10


select s.store_name, p.product_name, avg(t.quantity) as avg_quantity_sold
from transactions t left join stores s on t.store_id = s.store_id left join products p on t.product_id = p.product_id
group by s.store_name, p.product_name

------------------------------------------------------

11

select top 3 t.customer_id, c.first_name, sum(t.quantity) total_quantity_pur
from transactions t left join Customers c on t.customer_id = c.customer_id
group by c.first_name, t.customer_id
order by sum(t.quantity) desc

-------------------------------------------------------

12

select s.store_name, CONVERT(VARCHAR(7), t.transaction_date, 120) AS sale_month, sum(t.revenue) as total_revenue 
from transactions t left join stores s on t.store_id = s.store_id 
group by s.store_name, CONVERT(VARCHAR(7), t.transaction_date, 120)
order by store_name desc, sale_month desc


SELECT
    s.store_name,
    DATEPART(year, t.transaction_date) AS sale_year,
    DATEPART(month, t.transaction_date) AS sale_month_num,
    SUM(t.Revenue) AS total_revenue
FROM
     transactions t left join stores s ON t.store_id = s.store_id
GROUP BY
    s.store_name,
    DATEPART(year, t.transaction_date),
    DATEPART(month, t.transaction_date)
    order by s.store_name desc, sale_year desc, sale_month_num desc


    ---------------------------------------------------------------

    13

    select s.store_name, coalesce(sum(t.quantity), 0) as quantity_sold from transactions t left join stores s ON t.store_id = s.store_id
    group by s.store_name
    order by quantity_sold asc

    select s.store_name from transactions t left join stores s ON t.store_id = s.store_id
    where t.Revenue = 0
    

    -------------------------------------------------------------

    14


select top 1 p.product_name, avg(t.revenue / t.quantity) as avg_price 
from transactions t left join Products p on t.product_id = p.product_id 
group by p.product_name
order by avg_price desc