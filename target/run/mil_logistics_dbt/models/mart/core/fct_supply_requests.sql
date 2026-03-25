
  
    
    

    create  table
      "mil_logistics"."main"."fct_supply_requests"
  
    as (
      

with requests as (
    select * from "mil_logistics"."main_staging"."stg_supply_requests"
),

units as (
    select unit_id, unit_name, unit_type
    from "mil_logistics"."main_staging"."stg_units"
),

bases as (
    select base_id, base_name, city
    from "mil_logistics"."main_staging"."stg_bases"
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


    );
  
  
  