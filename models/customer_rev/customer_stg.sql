
select CUSTOMERID,
FIRSTNAME,
LASTNAME,
EMAIL,
PHONE,
ADDRESS,
CITY,
STATE,
ZIPCODE,
UPDATED_AT,
concat(firstname,' ', lastname) as customername

from {{ source('dbt','customers')  }}