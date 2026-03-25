
  
  create view "mil_logistics"."main_raw"."raw_supply_requests__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."supply_requests"
)

select
    cast(request_id as integer)       as request_id,
    cast(unit_id as integer)          as unit_id,
    cast(base_id as integer)          as base_id,
    trim(priority)                    as priority,
    trim(request_status)              as request_status,
    cast(requested_at as timestamp)   as requested_at,
    case
        when trim(cast(approved_at as varchar)) = '' then null
        else cast(approved_at as timestamp)
    end as approved_at,
    cast(updated_at as timestamp)     as updated_at
from source
  );
