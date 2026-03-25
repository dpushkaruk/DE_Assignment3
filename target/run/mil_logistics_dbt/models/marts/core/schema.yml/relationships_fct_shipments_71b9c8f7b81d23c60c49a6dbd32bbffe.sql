
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select origin_base_id as from_field
    from "mil_logistics"."main_marts"."fct_shipments"
    where origin_base_id is not null
),

parent as (
    select base_id as to_field
    from "mil_logistics"."main_marts"."dim_bases"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test