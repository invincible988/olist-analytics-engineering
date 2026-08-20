with order_items as (
    select
        order_id,
        sum(price) as total_revenue,
        sum(freight_value) as total_freight
    from {{ ref('stg_order_items') }}
    group by 1
),

order_payments as (
    select
        order_id,
        sum(payment_value) as total_paid
    from {{ ref('stg_order_payments') }}
    group by 1
)

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.purchased_at,
    o.customer_city,
    o.customer_state,
    coalesce(i.total_revenue, 0) as total_revenue,
    coalesce(i.total_freight, 0) as total_freight,
    coalesce(p.total_paid, 0) as total_paid
from {{ ref('int_orders_joined_with_customers') }} as o
left join order_items as i 
    on o.order_id = i.order_id
left join order_payments as p 
    on o.order_id = p.order_id