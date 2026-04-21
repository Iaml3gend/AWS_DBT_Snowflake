{{
    config(
        materialized = 'ephemeral'
    )
}}

with hosts as(
        select silver_host_id, 
        host_name, response_rate_tag, 
        
         hosts_created_at, is_superhost
        from {{ref('obt')}}

)
select * from hosts