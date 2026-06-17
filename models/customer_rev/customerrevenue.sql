{{ config(materialized='table') }}
select 
os.customerid,
c.customername,
sum(os.orders_count) as orderscount,
sum(os.revenue) as revenue

from {{ ref('orders_fact') }} os 
join {{ ref('customer_stg') }} c  on os.CUSTOMERID=c.CUSTOMERID
group by os.CUSTOMERID,c.customername