{{ config(materialized='table') }}
select 
o.ORDERID,
o.ORDERDATE,
o.CUSTOMERID,
o.EMPLOYEEID,
o.STOREID,
o.statuscd,
o.statusdesc,
count(distinct o.ORDERID) as orders_count,
sum(oi.TotalPrice) as revenue,
max(o.Updated_at) as updated_at
from {{ ref('orders_stg') }}  o
join {{ref('orderitems_stg')}} oi on o.ORDERID=oi.ORDERID
group by 1,2,3,4,5,6,7