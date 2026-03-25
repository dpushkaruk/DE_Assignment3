
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select origin_base_id
from "mil_logistics"."main_marts"."fct_shipments"
where origin_base_id is null



  
  
      
    ) dbt_internal_test