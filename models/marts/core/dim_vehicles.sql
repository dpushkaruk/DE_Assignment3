with vehicles as (
    select * from {{ ref('stg_vehicles') }}
),

bases as (
    select base_id, base_name, city
    from {{ ref('stg_bases') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['v.vehicle_id']) }} as vehicle_key,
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