

    MERGE INTO "mil_logistics"."main_marts"."fct_shipment_items" AS DBT_INTERNAL_DEST
        USING "fct_shipment_items__dbt_tmp20260325172321039075" AS DBT_INTERNAL_SOURCE
        
            
                
            
        
        ON (DBT_INTERNAL_SOURCE.shipment_item_id = DBT_INTERNAL_DEST.shipment_item_id)
    
    WHEN MATCHED
    THEN
        UPDATE BY NAME
    WHEN NOT MATCHED
        
    THEN
        INSERT BY NAME

  