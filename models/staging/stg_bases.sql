with raw as (
    select * from {{ ref('raw_bases') }}
)

select
    base_id,
    {{ clean_text('base_name') }}   as base_name,
    {{ clean_text('city') }}        as city,
    {{ clean_text('region') }}      as region,
    latitude,
    longitude,
    lower(trim(base_type))          as base_type,
    lower(trim(base_status))        as base_status,
    created_at,
    updated_at
from raw