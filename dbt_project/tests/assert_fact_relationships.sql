select 'orders_customers' as failed_check, f.order_id
from {{ ref('fct_orders') }} f
left join {{ ref('dim_customers') }} d
    on f.customer_id = d.customer_id
where d.customer_id is null

union all

select 'orders_dates', f.order_id
from {{ ref('fct_orders') }} f
left join {{ ref('dim_date') }} d
    on f.order_date = d.date_day
where d.date_day is null

union all

select 'items_products', f.order_id
from {{ ref('fct_order_items') }} f
left join {{ ref('dim_products') }} d
    on f.product_id = d.product_id
where d.product_id is null

union all

select 'items_sellers', f.order_id
from {{ ref('fct_order_items') }} f
left join {{ ref('dim_sellers') }} d
    on f.seller_id = d.seller_id
where d.seller_id is null

union all

select 'items_customers', f.order_id
from {{ ref('fct_order_items') }} f
left join {{ ref('dim_customers') }} d
    on f.customer_id = d.customer_id
where d.customer_id is null

union all

select 'items_dates', f.order_id
from {{ ref('fct_order_items') }} f
left join {{ ref('dim_date') }} d
    on f.order_date = d.date_day
where d.date_day is null