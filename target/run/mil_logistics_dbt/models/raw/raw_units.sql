
  
  create view "mil_logistics"."main_raw"."raw_units__dbt_tmp" as (
    with source as (
    select * from "mil_logistics"."main_raw"."units"
)

select
    cast(unit_id as integer)          as unit_id,
    trim(unit_name)                   as unit_name,
    trim(unit_type)                   as unit_type,
    cast(base_id as integer)          as base_id,
    cast(personnel_count as integer)  as personnel_count,
    trim(readiness_level)             as readiness_level,
    cast(created_at as timestamp)     as created_at,
    cast(updated_at as timestamp)     as updated_at
from source
  );
