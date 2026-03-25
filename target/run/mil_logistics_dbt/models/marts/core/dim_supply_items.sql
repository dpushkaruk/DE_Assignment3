
  
    
    

    create  table
      "mil_logistics"."main_marts"."dim_supply_items__dbt_tmp"
  
    as (
      with items as (
    select * from "mil_logistics"."main_staging"."stg_supply_items"
)

select
    md5(cast(coalesce(cast(item_id as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as item_key,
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
    );
  
  