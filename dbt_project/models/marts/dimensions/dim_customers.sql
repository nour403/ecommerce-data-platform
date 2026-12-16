{{ config(materialized='table') }}

select
    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    c.zip_code_prefix,
    g.latitude,
    g.longitude

from {{ ref('stg_olist__customers') }} c

left join {{ ref('int_geolocation_by_zip') }} g
    on c.zip_code_prefix = g.zip_code_prefix
    and c.customer_state = g.state