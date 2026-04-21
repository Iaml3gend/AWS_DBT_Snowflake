{{
    config(
        materialized = 'ephemeral'
    )
}}

with bookings as(
    select silver_booking_id, bookings_created_at, booking_status
    from {{ref('obt')}}
)
select * from bookings