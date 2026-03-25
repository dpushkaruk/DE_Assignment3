{{
    config(
        materialized='incremental',
        unique_key='request_id',
        incremental_strategy='merge'
    )
}}

with requests as (
    select * from {{ ref('stg_supply_requests') }}
),

units as (
    select unit_id, unit_name, unit_type
    from {{ ref('stg_units') }}
),

bases as (
    select base_id, base_name, city
    from {{ ref('stg_bases') }}
)

select
    r.request_id,
    r.unit_id,
    u.unit_name,
    u.unit_type,
    r.base_id,
    b.base_name,
    b.city,
    r.priority,
    r.request_status,
    r.requested_at,
    r.request_date,
    r.request_month,
    r.approved_at,
    r.hours_to_approve,
    r.updated_at
from requests r
left join units u on r.unit_id = u.unit_id
left join bases b on r.base_id = b.base_id

{% if is_incremental() %}
where r.updated_at > (select max(updated_at) from {{ this }})
{% endif %}