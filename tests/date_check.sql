SELECT
*
from {{ref('fact_orders')}}
where date(order_date)> CURRENT_DATE()
or order_date< '1970-01-01'