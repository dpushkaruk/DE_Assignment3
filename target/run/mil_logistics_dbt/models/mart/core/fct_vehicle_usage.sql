
  
    
    

    create  table
      "mil_logistics"."main"."fct_vehicle_usage"
  
    as (
      

with shipments as (
    select
        shipment_id,
        vehicle_id,
        ship_date,
        ship_month,
        total_weight_kg,
        is_delayed,
        shipment_status,
        updated_at
    from "mil_logistics"."main_staging"."stg_shipments"
    where vehicle_id is not null
),

vehicles as (
    select vehicle_id, vehicle_type, payload_capacity_kg
    from "mil_logistics"."main_staging"."stg_vehicles"
)

select
    s.shipment_id,
    s.vehicle_id,
    v.vehicle_type,
    v.payload_capacity_kg,
    s.ship_date,
    s.ship_month,
    s.total_weight_kg,
    round(s.total_weight_kg / nullif(v.payload_capacity_kg, 0) * 100, 1) as load_utilization_pct,
    s.is_delayed,
    s.shipment_status,
    s.updated_at
from shipments s
inner join vehicles v on s.vehicle_id = v.vehicle_id


    );
  
  
  