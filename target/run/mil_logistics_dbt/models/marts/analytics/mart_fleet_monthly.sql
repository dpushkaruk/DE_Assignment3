
  
    
    

    create  table
      "mil_logistics"."main_analytics"."mart_fleet_monthly__dbt_tmp"
  
    as (
      with usage as (
    select * from "mil_logistics"."main_marts"."fct_vehicle_usage"
)

select
    vehicle_type,
    ship_month,
    
    count(distinct shipment_id) as total_shipments,
    count(distinct vehicle_id) as unique_vehicles_used,
    sum(total_weight_kg) as total_weight_transported_kg,
    round(avg(load_utilization_pct), 2) as avg_load_utilization_pct,
    round(
        sum(case when is_delayed then 1 else 0 end)::numeric / count(*) * 100, 
        2
    ) as delay_rate_pct

from usage
where shipment_status in ('delivered', 'in_transit')
group by 
    vehicle_type,
    ship_month
    );
  
  