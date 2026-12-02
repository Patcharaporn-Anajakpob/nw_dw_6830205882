
select
    'legacy' as source_system,
    id as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    discount::decimal(10,2) as discount,
    status_id,
    date_allocated::date as date_allocated,
    purchase_order_id::bigint as purchase_order_id,
    inventory_id::bigint as inventory_id
from {{ source('raw', 'legacy_order_details') }}
