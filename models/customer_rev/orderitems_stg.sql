select ORDERID,
ORDERITEMID,
PRODUCTID,
QUANTITY,
UNITPRICE,
(quantity*unitprice) as TotalPrice,
UPDATED_AT
from {{ source('dbt','orderitems')}}