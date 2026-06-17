select 

ORDERID,
ORDERDATE,
CUSTOMERID,
EMPLOYEEID,
STOREID,
STATUS as statuscd,
case when status='01' then 'In Progress'
     when status ='02' then 'Completed'
     when status='03' then 'Cancelled'  else null end as statusdesc,

 case when STOREID=1000 then 'Online'
 else 'In-Store' end as Order_Channel ,  
UPDATED_AT,
current_timestamp as dbt_updated_at
from {{source('dbt','orders')}}