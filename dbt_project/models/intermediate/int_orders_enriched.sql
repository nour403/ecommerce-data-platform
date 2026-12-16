with orders as (

    select * from {{ ref('stg_olist__orders') }}

),

items as (

    select * from {{ ref('int_order_items_aggregated') }}

),

payments as (

    select * from {{ ref('int_order_payments_aggregated') }}

),

reviews as (

    select * from {{ ref('int_order_reviews_aggregated') }}

),

enriched as (

    select
        o.*,

        coalesce(i.item_count, 0) as item_count,
        i.distinct_product_count,
        i.total_item_value,
        i.total_freight_value,
        i.total_order_value,

        coalesce(p.payment_record_count, 0)
            as payment_record_count,
        p.payment_type_count,
        p.total_payment_value,

        coalesce(r.review_count, 0) as review_count,
        r.average_review_score,

        o.delivered_at::date - o.purchased_at::date
            as delivery_days,

        case
            when o.delivered_at is null
                or o.estimated_delivery_date is null
                then null
            when o.delivered_at::date > o.estimated_delivery_date
                then true
            else false
        end as is_late_delivery

    from orders o

    left join items i on o.order_id = i.order_id
    left join payments p on o.order_id = p.order_id
    left join reviews r on o.order_id = r.order_id

)

select * from enriched