
  
  create view "mil_logistics"."main_raw"."raw_shipments__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."shipments"
)

select
    cast(shipment_id as integer)       as shipment_id,
    nullif(trim(cast(request_id as varchar)), '')::integer as request_id,
    cast(origin_base_id as integer)    as origin_base_id,
    cast(destination_base_id as integer) as destination_base_id,
    cast(vehicle_id as integer)        as vehicle_id,
    trim(carrier)                      as carrier,
    trim(shipment_status)              as shipment_status,
    trim(priority)                     as priority,
    case
        when trim(cast(shipped_at as varchar)) = '' then null
        else cast(shipped_at as timestamp)
    end as shipped_at,
    cast(estimated_delivery_days as integer) as estimated_delivery_days,
    nullif(trim(cast(actual_delivery_days as varchar)), '')::integer as actual_delivery_days,
    case
        when trim(cast(delivered_at as varchar)) = '' then null
        else cast(delivered_at as timestamp)
    end as delivered_at,
    cast(total_weight_kg as decimal(10,1)) as total_weight_kg,
    cast(updated_at as timestamp)      as updated_at
from source
  );
