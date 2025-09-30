{{ config(materialized='table') }}

select
    customer_id,
    customer_name,
    sum(t.amount) as lifetime_revenue,
    min(t.order_date) as first_purchase_date,
    max(t.order_date) as latest_purchase_date,
    count(distinct order_id) as total_orders
from {{ ref('stg_transactions') }} t
join {{ ref('stg_customers') }} using (customer_id)
group by customer_id, customer_name
order by lifetime_revenue desc
