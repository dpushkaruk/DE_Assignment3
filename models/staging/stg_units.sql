with raw as (
    select * from {{ ref('raw_units') }}
)

select
    unit_id,
    {{ clean_text('unit_name') }}   as unit_name,
    lower(trim(unit_type))          as unit_type,
    base_id,
    personnel_count,
    lower(trim(readiness_level))    as readiness_level,
    created_at,
    updated_at
from raw