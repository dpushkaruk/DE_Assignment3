
  
  create view "mil_logistics"."main_staging"."stg_bases__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_bases"
)

select
    base_id,
    lower(trim(base_name))
   as base_name,
    lower(trim(city))
        as city,
    lower(trim(region))
      as region,
    latitude,
    longitude,
    lower(trim(base_type))          as base_type,
    lower(trim(base_status))        as base_status,
    created_at,
    updated_at
from raw
  );
