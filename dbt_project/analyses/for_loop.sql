{%set columns = ['booking_id', 'booking_date', 'booking_status']%}
{%set flag ='cancelled'%}
select 
{% for col in columns%}
{{col}}
{% if not loop.last %},{% endif %}
{% endfor %}
 from {{ref('bronze_bookings')}}
 {% if flag=='cancelled' %}
 where booking_status='cancelled' 
 {% endif %}
