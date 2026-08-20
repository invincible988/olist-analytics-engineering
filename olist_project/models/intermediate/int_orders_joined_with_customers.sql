select
    orders.order_id,
    orders.customer_id,
    orders.order_status,
    orders.purchased_at,
    customers.customer_city,
    customers.customer_state
from {{ ref('stg_orders') }} as orders
left join {{ ref('stg_customers') }} as customers
    on orders.customer_id = customers.customer_id