{{ config(materalized='incremental', unique_key = 'LISTING_ID')}}

select listing_id, host_id, property_type, room_type , city,
country, accommodates, bedrooms, bathrooms, price_per_night,
 {{value_tag('price_per_night')}} as value_tag from {{ref('raw_listings')}}