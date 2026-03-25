
    
    

select
    shipment_id as unique_field,
    count(*) as n_records

from "mil_logistics"."main_marts"."fct_shipments"
where shipment_id is not null
group by shipment_id
having count(*) > 1


