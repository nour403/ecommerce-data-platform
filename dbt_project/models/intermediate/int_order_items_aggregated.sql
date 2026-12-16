with order_items as (

    select * from {{ ref('stg_olist__order_items') }}

),

aggregated as (

    select
        order_id,
        count(*) as item_count,
        count(distinct product_id) as distinct_product_count,
        sum(price) as total_item_value,
        sum(freight_value) as total_freight_value,
        sum(price + freight_value) as total_order_value

    from order_items

    group by order_id

)

select * from aggregated