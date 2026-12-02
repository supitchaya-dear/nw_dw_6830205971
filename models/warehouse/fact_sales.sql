with orders as (
    select
        'current' as source_system,
        order_id,
        employee_id,
        customer_id,
        strptime(order_date, '%m/%d/%Y %H:%M:%S')::date as order_date,
        strptime(shipped_date, '%m/%d/%Y %H:%M:%S')::date as shipped_date,
        shipper_id,
        strptime(paid_date, '%m/%d/%Y %H:%M:%S')::date as paid_date
    from {{ ref('stg_orders') }}
    union all
    select
        'legacy' as source_system,
        legacy_order_id as order_id,
        employee_id,
        customer_id,
        cast(order_date as date) as order_date,
        cast(shipped_date as date) as shipped_date,
        shipper_id,
        cast(paid_date as date) as paid_date
    from {{ ref('stg_legacy_orders') }}
),

details as (
    select 'current' as source_system, * from {{ ref('stg_order_details') }}
    union all
    select 'legacy' as source_system, * from {{ ref('stg_legacy_order_details') }}
)

select
    d.source_system,
    d.order_id,
    dt.date_key as order_date_key,
    c.customer_key,
    e.employee_key,
    p.product_key,
    coalesce(s.shipper_key, 0) as shipper_key,
    d.quantity,
    d.unit_price,
    d.discount,
    d.quantity * d.unit_price * (1 - d.discount) as net_amount,
    d.status_id,
    d.date_allocated,
    d.purchase_order_id,
    d.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from details as d
join orders as o using (source_system, order_id)
join {{ ref('dim_date') }} as dt on o.order_date = dt.full_date
join {{ ref('dim_customer') }} as c on o.customer_id = c.customer_id
join {{ ref('dim_employee') }} as e on o.employee_id = e.employee_id
join {{ ref('dim_product') }} as p on d.product_id = p.product_id
left join {{ ref('dim_shipper') }} as s on o.shipper_id = s.shipper_id