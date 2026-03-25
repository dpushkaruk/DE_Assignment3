with items as (
    select * from {{ ref('stg_supply_items') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['item_id']) }} as item_key,
    item_id,
    item_name,
    category,
    unit_of_measure,
    unit_cost,
    weight_kg,
    is_hazardous,
    cost_tier,
    created_at,
    updated_at
from items