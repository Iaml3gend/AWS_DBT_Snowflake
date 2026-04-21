{{
    config(
        materialized = 'ephemeral'
    )
}}

with listings as(
        select listing_id, property_type, room_type,city, country,
         accommodates, bedrooms, bathrooms, value_tag,bookings_created_at
        from {{ref('obt')}}

)
select * from listings