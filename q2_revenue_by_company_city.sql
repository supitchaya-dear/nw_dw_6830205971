-- Q2 ลูกค้า 5 อันดับแรกตามยอดขาย และอยู่เมืองใด
select
    c.customer_company as company,
    c.city,
    count(distinct (f.source_system, f.order_id)) as orders,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_customer c using (customer_key)
group by c.customer_id, c.customer_company, c.city
order by revenue desc
limit 5;