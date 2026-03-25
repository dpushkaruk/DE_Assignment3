
  
    
    

    create  table
      "mil_logistics"."main"."fct_shipment_items"
  
    as (
      

with items as (
    select * from "mil_logistics"."main_staging"."stg_shipment_items"
),

shipments as (
    select
        shipment_id,
        request_id,
        origin_base_id,
        destination_base_id,
        shipment_status,
        carrier,
        priority,
        ship_date,
        ship_month,
        is_delayed
    from "mil_logistics"."main_staging"."stg_shipments"
),

supply as (
    select item_id, category, weight_kg
    from "mil_logistics"."main_staging"."stg_supply_items"
)

select
    i.shipment_item_id,
    i.shipment_id,
    s.request_id,
    i.item_id,
    s.origin_base_id,
    s.destination_base_id,
    s.shipment_status,
    s.carrier,
    s.priority,
    s.ship_date,
    s.ship_month,
    s.is_delayed,
    sup.category as item_category,
    i.quantity,
    i.unit_cost,
    i.line_total,
    i.line_weight_kg,
    i.updated_at
from items i
inner join shipments s on i.shipment_id = s.shipment_id
inner join supply sup on i.item_id = sup.item_id


    );
  
  
  