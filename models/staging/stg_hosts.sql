--default is view, but can be changed to table if needed
{{
    config(
        materialized='view'
    )

}}

select 
    id as host_id,
    initcap(name) as name,
    case
        when is_superhost = 'f' then 'False'
        else 'True'
    end as is_superhost,
    created_at,
    updated_at

from {{source('airbnb', 'hosts')}}
