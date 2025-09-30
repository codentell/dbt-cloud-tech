{{ config(materialized="table") }}

select c.city, round(sum(t.amount) / count(distinct t.order_id), 2) as avg_order_value
from {{ ref("stg_transactions") }} t
join {{ ref("stg_customers") }} c using (customer_id)
group by 1
order by avg_order_value desc
