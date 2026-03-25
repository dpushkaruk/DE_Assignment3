
  
    
    

    create  table
      "mil_logistics"."main_marts"."dim_vehicles__dbt_tmp"
  
    as (
      with vehicles as (
    select * from "mil_logistics"."main_staging"."stg_vehicles"
),

bases as (
    select base_id, base_name, city
    from "mil_logistics"."main_staging"."stg_bases"
)

select
    md5(cast(coalesce(cast(v.vehicle_id as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as vehicle_key,
    v.vehicle_id,
    v.vehicle_name,
    v.vehicle_type,
    v.fuel_type,
    v.payload_capacity_kg,
    v.odometer_km,
    v.vehicle_status,
    v.mileage_tier,
    v.last_inspection_date,
    b.base_name as home_base,
    b.city as home_city,
    v.created_at,
    v.updated_at
from vehicles v
left join bases b on v.base_id = b.base_id
    );
  
  