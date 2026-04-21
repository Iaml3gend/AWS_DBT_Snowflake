{{config(materialized = 'incremental' , unique_key='host_id')}}

select *, {{response_rate_tag('response_rate')}} as response_rate_tag
 from {{ref('raw_hosts')}}