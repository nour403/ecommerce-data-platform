with source as (

    select * from {{ source('olist', 'orders') }}

),

renamed as (

    select
        trim(order_id) as order_id,
        trim(customer_id) as customer_id,
        lower(trim(order_status)) as order_status,

        cast(nullif(trim(order_purchase_timestamp), '') as timestamp)
            as purchased_at,

        cast(nullif(trim(order_approved_at), '') as timestamp)
            as approved_at,

        cast(nullif(trim(order_delivered_carrier_date), '') as timestamp)
            as shipped_at,

        cast(nullif(trim(order_delivered_customer_date), '') as timestamp)
            as delivered_at,

        cast(nullif(trim(order_estimated_delivery_date), '') as date)
            as estimated_delivery_date

    from source

)

select * from renamed