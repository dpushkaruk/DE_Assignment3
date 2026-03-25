

    MERGE INTO "mil_logistics"."main_marts"."fct_vehicle_turnaround" AS DBT_INTERNAL_DEST
        USING "fct_vehicle_turnaround__dbt_tmp20260325172320976422" AS DBT_INTERNAL_SOURCE
        
            
                
            
        
        ON (DBT_INTERNAL_SOURCE.shipment_id = DBT_INTERNAL_DEST.shipment_id)
    
    WHEN MATCHED
    THEN
        UPDATE BY NAME
    WHEN NOT MATCHED
        
    THEN
        INSERT BY NAME

  