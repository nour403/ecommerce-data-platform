select 'order_count_mismatch' as failed_check

where
    (select count(*) from {{ ref('stg_olist__orders') }})
    is distinct from
    (select count(*) from {{ ref('int_orders_enriched') }})

union all

select 'payment_total_mismatch' as failed_check

where
    (select sum(payment_value)
     from {{ ref('stg_olist__order_payments') }})
    is distinct from
    (select sum(total_payment_value)
     from {{ ref('int_orders_enriched') }})

union all

select 'item_total_mismatch' as failed_check

where
    (select sum(price)
     from {{ ref('stg_olist__order_items') }})
    is distinct from
    (select sum(total_item_value)
     from {{ ref('int_orders_enriched') }})