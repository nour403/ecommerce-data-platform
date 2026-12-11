with source as (

    select * from {{ source('olist', 'geolocation') }}

),

renamed as (

    select
        lpad(trim(geolocation_zip_code_prefix), 5, '0')
            as zip_code_prefix,

        cast(nullif(trim(geolocation_lat), '') as numeric)
            as latitude,

        cast(nullif(trim(geolocation_lng), '') as numeric)
            as longitude,

        lower(trim(geolocation_city)) as city,
        upper(trim(geolocation_state)) as state

    from source

)

select * from renamed