
with order_details as (
    select * from {{ ref('stg_order_details') }}
    union all
    select * from {{ ref('stg_legacy_order_details') }}
),

orders as (
    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        shipper_id,
        ship_name,
        ship_address,
        ship_city,
        ship_state_province,
        ship_zip_postal_code,
        ship_country_region,
        shipping_fee,
        taxes,
        payment_type,
        paid_date,
        notes,
        tax_rate,
        tax_status_id,
        order_status_id
    from {{ ref('stg_orders') }}
    union all
    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        shipper_id,
        ship_name,
        ship_address,
        ship_city,
        ship_state_province,
        ship_zip_postal_code,
        ship_country_region,
        shipping_fee,
        taxes,
        payment_type,
        paid_date,
        notes,
        tax_rate,
        tax_status_id,
        order_status_id
    from {{ ref('stg_legacy_orders') }}
)

select
    od.source_system,
    od.order_id,
    cast(strftime(o.order_date, '%Y%m%d') as integer) as order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    coalesce(ds.shipper_key, 0) as shipper_key,
    od.quantity,
    od.unit_price,
    od.discount,
    od.quantity * od.unit_price * (1 - od.discount) as net_amount,
    od.status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp

from order_details od
join orders o
    using (source_system, order_id)
join {{ ref('dim_date') }} dt
    on o.order_date = dt.full_date
join {{ ref('dim_customer') }} dc
    on o.customer_id = dc.customer_id
join {{ ref('dim_employee') }} de
    on o.employee_id = de.employee_id
join {{ ref('dim_product') }} dp
    on od.product_id = dp.product_id
left join {{ ref('dim_shipper') }} ds
    on o.shipper_id = ds.shipper_id
