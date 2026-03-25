{{
    config(
        materialized='incremental',
        unique_key='shipment_item_id',
        incremental_strategy='merge'
    )
}}

with items as (
    select * from {{ ref('stg_shipment_items') }}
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
    from {{ ref('stg_shipments') }}
),

supply as (
    select item_id, category, weight_kg
    from {{ ref('stg_supply_items') }}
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

{% if is_incremental() %}
where i.updated_at > (select max(updated_at) from {{ this }})
{% endif %}