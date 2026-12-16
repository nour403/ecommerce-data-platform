{{ config(materialized='table') }}

with date_range as (

    select
        least(
            min(purchased_at::date),
            min(delivered_at::date),
            min(estimated_delivery_date)
        ) as start_date,

        greatest(
            max(purchased_at::date),
            max(delivered_at::date),
            max(estimated_delivery_date)
        ) as end_date

    from {{ ref('stg_olist__orders') }}

),

dates as (

    select generate_series(
        start_date::timestamp,
        end_date::timestamp,
        interval '1 day'
    )::date as date_day

    from date_range

)

select
    date_day,
    extract(year from date_day)::integer as year,
    extract(quarter from date_day)::integer as quarter,
    extract(month from date_day)::integer as month_number,
    trim(to_char(date_day, 'Month')) as month_name,
    extract(day from date_day)::integer as day_of_month,
    extract(isodow from date_day)::integer as day_of_week,
    extract(isodow from date_day) in (6, 7) as is_weekend

from dates