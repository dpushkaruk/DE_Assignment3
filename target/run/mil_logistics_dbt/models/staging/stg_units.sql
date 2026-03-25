
  
  create view "mil_logistics"."main_staging"."stg_units__dbt_tmp" as (
    with raw as (
    select * from "mil_logistics"."main_raw"."raw_units"
)

select
    unit_id,
    lower(trim(unit_name))
   as unit_name,
    lower(trim(unit_type))          as unit_type,
    base_id,
    personnel_count,
    lower(trim(readiness_level))    as readiness_level,
    created_at,
    updated_at
from raw
  );
