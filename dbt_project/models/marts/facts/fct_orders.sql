{{ config(materialized='table') }}

select
    order_id,
    customer_id,
    purchased_at::date as order_date,
    order_status,

    purchased_at,
    approved_at,
    shipped_at,
    delivered_at,
    estimated_delivery_date,

    item_count,
    distinct_product_count,
    total_item_value,
    total_freight_value,
    total_order_value,

    payment_record_count,
    total_payment_value,

    review_count,
    average_review_score,

    delivery_days,
    is_late_delivery

from {{ ref('int_orders_enriched') }}