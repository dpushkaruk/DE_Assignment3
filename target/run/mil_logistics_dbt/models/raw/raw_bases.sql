
  
  create view "mil_logistics"."main_raw"."raw_bases__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."bases"
)

select
    cast(base_id as integer)       as base_id,
    trim(base_name)                as base_name,
    trim(city)                     as city,
    trim(region)                   as region,
    cast(latitude as decimal(8,4)) as latitude,
    cast(longitude as decimal(8,4)) as longitude,
    trim(base_type)                as base_type,
    trim(base_status)              as base_status,
    cast(created_at as timestamp)  as created_at,
    cast(updated_at as timestamp)  as updated_at
from source
  );
