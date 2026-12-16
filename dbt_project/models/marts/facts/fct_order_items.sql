{{ config(materialized='table') }}

select
    i.order_id,
    i.order_item_id,
    i.product_id,
    i.seller_id,

    o.customer_id,
    o.purchased_at::date as order_date,
    o.order_status,

    i.shipping_limit_at,
    i.price,
    i.freight_value,
    i.price + i.freight_value as item_total_value

from {{ ref('stg_olist__order_items') }} i

left join {{ ref('stg_olist__orders') }} o
    on i.order_id = o.order_id