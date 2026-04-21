{% set configs = [
    {
        "table":"airbnb.silver.silver_listings",
        "columns": "silver_listings.*",
        "alias":"silver_listings"

    },
    {
        "table":"airbnb.silver.silver_bookings",
        "columns": "silver_bookings.booking_id as silver_booking_id, silver_bookings.listing_id as bookings_listing_id,  silver_bookings.total_bookings_amount, silver_bookings.booking_status, silver_bookings.created_at as bookings_created_at",
        "alias":"silver_bookings",
        "join_condition":"silver_bookings.listing_id = silver_listings.listing_id"

    },
    {
        "table":"airbnb.silver.silver_hosts",
        "columns": "silver_hosts.host_id as silver_host_id, silver_hosts.host_name, silver_hosts.host_since, silver_hosts.response_rate_tag, silver_hosts.response_rate, silver_hosts.created_at as hosts_created_at, silver_hosts.is_superhost",
        "alias":"silver_hosts",
        "join_condition":"silver_hosts.host_id = silver_listings.host_id"
    }
] %}

select 
{%for config in configs%}
{{config['columns']}}{% if not loop.last %},
{% endif %}
{%endfor%}
from
{%for config in configs%}
{%if loop.first %}
{{config['table']}} as {{config['alias']}}
{%else%}
left join 
{{config['table']}} as {{config['alias']}}
on
{{config['join_condition']}}
{% endif %}
{%endfor%}