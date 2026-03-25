
  
  create view "mil_logistics"."main_raw"."raw_supply_items__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."supply_items"
)

select
    cast(item_id as integer)           as item_id,
    trim(item_name)                    as item_name,
    trim(category)                     as category,
    trim(unit_of_measure)              as unit_of_measure,
    cast(unit_cost as decimal(10,2))   as unit_cost,
    cast(weight_kg as decimal(10,2))   as weight_kg,
    cast(is_hazardous as boolean)      as is_hazardous,
    cast(created_at as timestamp)      as created_at,
    cast(updated_at as timestamp)      as updated_at
from source
  );
