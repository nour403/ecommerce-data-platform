select 'orders_customers' as relationship, o.order_id as record_id
from {{ ref('stg_olist__orders') }} o
left join {{ ref('stg_olist__customers') }} c
    on o.customer_id = c.customer_id
where c.customer_id is null

union all

select 'items_products', i.order_id
from {{ ref('stg_olist__order_items') }} i
left join {{ ref('stg_olist__products') }} p
    on i.product_id = p.product_id
where p.product_id is null

union all

select 'items_sellers', i.order_id
from {{ ref('stg_olist__order_items') }} i
left join {{ ref('stg_olist__sellers') }} s
    on i.seller_id = s.seller_id
where s.seller_id is null

union all

select 'reviews_orders', r.review_id
from {{ ref('stg_olist__order_reviews') }} r
left join {{ ref('stg_olist__orders') }} o
    on r.order_id = o.order_id
where o.order_id is null