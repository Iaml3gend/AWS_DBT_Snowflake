{{ config(materialized='incremental') }}

select * from {{ source('staging', 'listings')  }}

{% if is_incremental() %}

where created_at > (select coalesce(max(created_at), '1900-12-26T14:15:54.011160') 
from {{this}})

{%endif%}