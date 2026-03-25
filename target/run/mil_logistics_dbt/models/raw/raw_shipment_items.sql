
  
  create view "mil_logistics"."main_raw"."raw_shipment_items__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."shipment_items"
)

select
    cast(shipment_item_id as integer)   as shipment_item_id,
    cast(shipment_id as integer)        as shipment_id,
    cast(item_id as integer)            as item_id,
    cast(quantity as integer)            as quantity,
    cast(unit_cost as decimal(10,2))    as unit_cost,
    cast(line_weight_kg as decimal(10,1)) as line_weight_kg,
    cast(updated_at as timestamp)       as updated_at
from source
  );
