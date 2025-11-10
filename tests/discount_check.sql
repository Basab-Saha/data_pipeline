select *
from {{ ref('fact_orders') }}
where total_discounted_amount < 0