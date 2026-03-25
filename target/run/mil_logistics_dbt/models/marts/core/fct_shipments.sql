

    MERGE INTO "mil_logistics"."main_marts"."fct_shipments" AS DBT_INTERNAL_DEST
        USING "fct_shipments__dbt_tmp20260325172320950154" AS DBT_INTERNAL_SOURCE
        
            
                
            
        
        ON (DBT_INTERNAL_SOURCE.shipment_id = DBT_INTERNAL_DEST.shipment_id)
    
    WHEN MATCHED
    THEN
        UPDATE BY NAME
    WHEN NOT MATCHED
        
    THEN
        INSERT BY NAME

  