
  
  create view "mil_logistics"."main_staging"."stg_supply_items__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_supply_items"
)

select
    item_id,
    lower(trim(item_name))
   as item_name,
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
  );
