
  
  create view "mil_logistics"."main_staging"."stg_supply_requests__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_supply_requests"
)

select
    request_id,
    unit_id,
    base_id,
    lower(trim(priority))           as priority,
    lower(trim(request_status))     as request_status,
    requested_at,
    approved_at,
    cast(requested_at as date)      as request_date,
    date_trunc('month', requested_at) as request_month,
    datediff('hour', requested_at, approved_at) as hours_to_approve,
    updated_at
from raw
  );
