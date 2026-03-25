

    MERGE INTO "mil_logistics"."main_marts"."fct_vehicle_usage" AS DBT_INTERNAL_DEST
        USING "fct_vehicle_usage__dbt_tmp20260325172321326040" AS DBT_INTERNAL_SOURCE
        
            
                
            
        
        ON (DBT_INTERNAL_SOURCE.shipment_id = DBT_INTERNAL_DEST.shipment_id) AND (DBT_INTERNAL_DEST.ship_date >= current_date - interval 3 month)
    
    WHEN MATCHED
    THEN
        UPDATE BY NAME
    WHEN NOT MATCHED
        
    THEN
        INSERT BY NAME

  