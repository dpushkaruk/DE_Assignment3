
    
    

with all_values as (

    select
        priority as value_field,
        count(*) as n_records

    from "mil_logistics"."main_marts"."fct_shipments"
    group by priority

)

select *
from all_values
where value_field not in (
    'low','medium','high','critical'
)


