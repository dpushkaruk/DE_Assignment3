
    
    

select
    base_id as unique_field,
    count(*) as n_records

from "mil_logistics"."main_marts"."dim_bases"
where base_id is not null
group by base_id
having count(*) > 1


