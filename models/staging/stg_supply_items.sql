with raw as (
    select * from {{ ref('raw_supply_items') }}
)

select
    item_id,
    {{ clean_text('item_name') }}   as item_name,
    lower(trim(category))           as category,
    lower(trim(unit_of_measure))    as unit_of_measure,
    unit_cost,
    weight_kg,
    is_hazardous,
    case
        when unit_cost >= 3000 then 'high_value'
        when unit_cost >= 500  then 'medium_value'
        else 'standard'
    end as cost_tier,
    created_at,
    updated_at
from raw