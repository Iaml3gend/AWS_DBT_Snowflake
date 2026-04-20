{% set flag = 5 %}

select * from {{ ref('bronze_bookings') }}
{% if flag==1 %}
where nights_booked = 1
{% elif flag==2 %}
where nights_booked >2
{% else %}
where nights_booked >10
{% endif %}