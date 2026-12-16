{{ config(materialized='table') }}

select
    s.seller_id,
    s.seller_city,
    s.seller_state,
    s.zip_code_prefix,
    g.latitude,
    g.longitude

from {{ ref('stg_olist__sellers') }} s

left join {{ ref('int_geolocation_by_zip') }} g
    on s.zip_code_prefix = g.zip_code_prefix
    and s.seller_state = g.state