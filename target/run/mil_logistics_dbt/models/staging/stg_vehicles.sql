
  
  create view "mil_logistics"."main_staging"."stg_vehicles__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_vehicles"
)

select
    vehicle_id,
    lower(trim(vehicle_name))
  as vehicle_name,
    lower(trim(vehicle_type))         as vehicle_type,
    lower(trim(fuel_type))            as fuel_type,
    payload_capacity_kg,
    base_id,
    odometer_km,
    lower(trim(vehicle_status))       as vehicle_status,
    last_inspection_date,
    case
        when odometer_km > 150000 then 'high'
        when odometer_km > 80000  then 'medium'
        else 'low'
    end as mileage_tier,
    created_at,
    updated_at
from raw
  );
