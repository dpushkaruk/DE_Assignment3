

    MERGE INTO "mil_logistics"."main_marts"."fct_supply_requests" AS DBT_INTERNAL_DEST
        USING "fct_supply_requests__dbt_tmp20260325172321332804" AS DBT_INTERNAL_SOURCE
        
            
                
            
        
        ON (DBT_INTERNAL_SOURCE.request_id = DBT_INTERNAL_DEST.request_id)
    
    WHEN MATCHED
    THEN
        UPDATE BY NAME
    WHEN NOT MATCHED
        
    THEN
        INSERT BY NAME

  