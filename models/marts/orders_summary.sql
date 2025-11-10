select 
    order_key,
    sum(extended_price) as total_order_price,
    sum(discounted_amount) as total_discounted_amount
from {{ ref('fact_line_orders') }} 
group by order_key