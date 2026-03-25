
    
    

select
    shipment_id as unique_field,
    count(*) as n_records

from "mil_logistics"."main_marts"."fct_vehicle_turnaround"
where shipment_id is not null
group by shipment_id
having count(*) > 1


