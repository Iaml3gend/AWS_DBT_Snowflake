{{ config(materalized='incremental', unique_key = 'BOOKING_ID')}}

select booking_id,
listing_id,
 {{total_bookings_amount('nights_booked', 'booking_amount', 'cleaning_fee', 'service_fee')}} 
 as total_bookings_amount,
 booking_status, created_at  from {{ref('raw_bookings')}}