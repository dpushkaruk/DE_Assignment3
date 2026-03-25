
  
    
    

    create  table
      "mil_logistics"."main_marts"."dim_bases__dbt_tmp"
  
    as (
      with bases as (
    select * from "mil_logistics"."main_staging"."stg_bases"
)

select
    md5(cast(coalesce(cast(base_id as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as base_key,
    base_id,
    base_name,
    city,
    region,
    latitude,
    longitude,
    base_type,
    base_status,
    created_at,
    updated_at
from bases
    );
  
  