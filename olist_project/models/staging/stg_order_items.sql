select
    order_id,
    product_id,
    price,
    freight_value
from {{ source('olist', 'olist_order_items_dataset') }}