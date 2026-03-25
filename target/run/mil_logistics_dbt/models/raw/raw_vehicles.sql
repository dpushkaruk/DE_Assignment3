
  
  create view "mil_logistics"."main_raw"."raw_vehicles__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."vehicles"
)

select
    cast(vehicle_id as integer)            as vehicle_id,
    trim(vehicle_name)                     as vehicle_name,
    trim(vehicle_type)                     as vehicle_type,
    trim(fuel_type)                        as fuel_type,
    cast(payload_capacity_kg as integer)   as payload_capacity_kg,
    cast(base_id as integer)               as base_id,
    cast(odometer_km as integer)           as odometer_km,
    trim(vehicle_status)                   as vehicle_status,
    cast(last_inspection_date as date)     as last_inspection_date,
    cast(created_at as timestamp)          as created_at,
    cast(updated_at as timestamp)          as updated_at
from source
  );
