{{
    config(
        materialized='incremental',
        unique_key='shipment_id',
        incremental_strategy='merge'
    )
}}

with shipments as (
    select * from {{ ref('stg_shipments') }}
),

origin as (
    select base_id, base_name, city from {{ ref('stg_bases') }}
),

dest as (
    select base_id, base_name, city from {{ ref('stg_bases') }}
)

select
    s.shipment_id,
    s.request_id,
    s.origin_base_id,
    o.base_name as origin_base_name,
    o.city as origin_city,
    s.destination_base_id,
    d.base_name as destination_base_name,
    d.city as destination_city,
    s.vehicle_id,
    s.carrier,
    s.shipment_status,
    s.priority,
    s.shipped_at,
    s.ship_date,
    s.ship_month,
    s.estimated_delivery_days,
    s.actual_delivery_days,
    s.delivered_at,
    s.total_weight_kg,
    s.is_delayed,
    s.delay_days,
    s.updated_at
from shipments s
left join origin o on s.origin_base_id = o.base_id
left join dest d on s.destination_base_id = d.base_id

{% if is_incremental() %}
where s.updated_at > (select max(updated_at) from {{ this }})
{% endif %}