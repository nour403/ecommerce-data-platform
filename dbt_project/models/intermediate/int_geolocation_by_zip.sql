{{ config(materialized='table') }}

with geolocation as (

    select * from {{ ref('stg_olist__geolocation') }}

),

aggregated as (

    select
        zip_code_prefix,
        city,
        state,
        avg(latitude) as latitude,
        avg(longitude) as longitude,
        count(*) as observation_count

    from geolocation

    where latitude between -90 and 90
      and longitude between -180 and 180

    group by zip_code_prefix, city, state

),

ranked as (

    select *,
        row_number() over (
            partition by zip_code_prefix
            order by observation_count desc, state, city
        ) as location_rank

    from aggregated

)

select
    zip_code_prefix,
    city,
    state,
    latitude,
    longitude,
    observation_count

from ranked

where location_rank = 1