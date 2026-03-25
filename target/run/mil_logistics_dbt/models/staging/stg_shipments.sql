
  
  create view "mil_logistics"."main_staging"."stg_shipments__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_shipments"
)

select
    shipment_id,
    request_id,
    origin_base_id,
    destination_base_id,
    vehicle_id,
    lower(trim(carrier))              as carrier,
    lower(trim(shipment_status))      as shipment_status,
    lower(trim(priority))             as priority,
    shipped_at,
    estimated_delivery_days,
    actual_delivery_days,
    delivered_at,
    total_weight_kg,
    cast(shipped_at as date)          as ship_date,
    date_trunc('month', shipped_at)   as ship_month,
    case
        when actual_delivery_days > estimated_delivery_days then true
        else false
    end as is_delayed,
    coalesce(actual_delivery_days - estimated_delivery_days, 0) as delay_days,
    updated_at
from raw
  );
