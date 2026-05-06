select 
    id as listing_id,
    listing_url,
    initcap(name) as name,
    upper(room_type) as room_type,
    minimum_nights,
    host_id,
    replace(price, '$', '')::int as price,
    created_at,
    updated_at
from {{source('airbnb', 'listings')}}

