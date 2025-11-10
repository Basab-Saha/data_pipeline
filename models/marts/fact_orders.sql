select 
    orders.*,
    orders_summary.total_order_price,
    orders_summary.total_discounted_amount
from {{ref('orders')}} as orders
join {{ref('orders_summary')}} as orders_summary
on orders.order_key = orders_summary.order_key