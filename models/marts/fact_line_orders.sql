select 

    line_items.line_item_key,
    line_items.order_key,
    line_items.line_number,
    line_items.supplier_key,
    line_items.part_key,
    orders.customer_key,
    orders.order_date,

    line_items.extended_price,
    round({{ discounted_price('line_items.extended_price', 'line_items.discount_percentage') }},2) as discounted_amount

from {{ref('line_items')}} as line_items
join {{ref('orders')}} as orders
on line_items.order_key = orders.order_key