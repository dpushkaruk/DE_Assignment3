{{
    config(
        materialized='incremental',
        unique_key='shipment_id',
        incremental_strategy='merge'
    )
}}

with shipments as (
    select
        shipment_id,
        vehicle_id,
        origin_base_id,
        destination_base_id,
        shipped_at,
        delivered_at,
        total_weight_kg,
        shipment_status,
        updated_at
    from {{ ref('stg_shipments') }}
    where vehicle_id is not null
    
    {% if is_incremental() %}
        and shipped_at >= (
            select max(shipped_at) - interval 30 day
            from {{ this }}
        )
    {% endif %}
),

turnaround_calc as (
    select
        shipment_id,
        vehicle_id,
        origin_base_id,
        destination_base_id,
        shipped_at,
        delivered_at,
        total_weight_kg,
        shipment_status,
        updated_at,
        lag(delivered_at) over (
            partition by vehicle_id
            order by shipped_at
        ) as prev_delivery_at
        
    from shipments
)

select
    shipment_id,
    vehicle_id,
    origin_base_id,
    destination_base_id,
    shipped_at,
    delivered_at,
    prev_delivery_at,
    date_diff('hour', prev_delivery_at, shipped_at) as idle_turnaround_hours,
    
    total_weight_kg,
    shipment_status,
    updated_at
from turnaround_calc

{% if is_incremental() %}
where updated_at > (select max(updated_at) from {{ this }})
{% endif %}