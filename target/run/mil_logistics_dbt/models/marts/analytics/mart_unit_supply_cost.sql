
  
    
    

    create  table
      "mil_logistics"."main_analytics"."mart_unit_supply_cost__dbt_tmp"
  
    as (
      with items as (
    select * from "mil_logistics"."main_marts"."fct_shipment_items"
),

requests as (
    select * from "mil_logistics"."main_marts"."fct_supply_requests"
)

select
    r.unit_name,
    r.unit_type,
    r.base_name as stationed_base,
    i.item_category,
    r.request_month,
    
    count(distinct r.request_id) as total_requests,
    sum(i.quantity) as total_items_requested,
    sum(i.line_weight_kg) as total_weight_received_kg,
    sum(i.line_total) as total_spend,
    
    round(
        sum(case when i.is_delayed then 1 else 0 end)::numeric / count(*) * 100, 
        2
    ) as delayed_item_pct

from requests r
inner join items i 
    on r.request_id = i.request_id
group by 
    r.unit_name,
    r.unit_type,
    r.base_name,
    i.item_category,
    r.request_month
    );
  
  