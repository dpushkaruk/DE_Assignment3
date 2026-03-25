
  
  create view "mil_logistics"."main_staging"."stg_shipment_items__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_shipment_items"
)

select
    shipment_item_id,
    shipment_id,
    item_id,
    quantity,
    unit_cost,
    round(quantity * unit_cost, 2)    as line_total,
    line_weight_kg,
    updated_at
from raw
  );
