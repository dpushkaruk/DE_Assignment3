with bases as (
    select * from {{ ref('stg_bases') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['base_id']) }} as base_key,
    base_id,
    base_name,
    city,
    region,
    latitude,
    longitude,
    base_type,
    base_status,
    created_at,
    updated_at
from bases