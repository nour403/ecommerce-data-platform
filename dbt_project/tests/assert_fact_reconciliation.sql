select 'orders_count_mismatch' as failed_check
where
    (select count(*) from {{ ref('stg_olist__orders') }})
    is distinct from
    (select count(*) from {{ ref('fct_orders') }})

union all

select 'items_count_mismatch'
where
    (select count(*) from {{ ref('stg_olist__order_items') }})
    is distinct from
    (select count(*) from {{ ref('fct_order_items') }})

union all

select 'sales_total_mismatch'
where
    (select sum(price) from {{ ref('stg_olist__order_items') }})
    is distinct from
    (select sum(price) from {{ ref('fct_order_items') }})

union all

select 'payment_total_mismatch'
where
    (select sum(payment_value)
     from {{ ref('stg_olist__order_payments') }})
    is distinct from
    (select sum(total_payment_value)
     from {{ ref('fct_orders') }})

union all

select 'freight_total_mismatch'
where
    (select sum(freight_value)
     from {{ ref('stg_olist__order_items') }})
    is distinct from
    (select sum(freight_value)
     from {{ ref('fct_order_items') }})