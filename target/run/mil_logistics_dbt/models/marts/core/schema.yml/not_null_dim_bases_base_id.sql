
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select base_id
from "mil_logistics"."main_marts"."dim_bases"
where base_id is null



  
  
      
    ) dbt_internal_test