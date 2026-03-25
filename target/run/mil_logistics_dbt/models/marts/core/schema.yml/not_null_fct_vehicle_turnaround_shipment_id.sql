
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select shipment_id
from "mil_logistics"."main_marts"."fct_vehicle_turnaround"
where shipment_id is null



  
  
      
    ) dbt_internal_test