{{ config(materialized='table') }}

with customer_activity as (
    select
        t.customer_id,
        count(distinct t.order_id) as order_count
    from {{ ref('stg_transactions') }} t
    group by customer_id
),
repeat_customers as (
    select count(*) as repeat_count
    from customer_activity
    where order_count > 1
),
all_customers as (
    select count(*) as total_count
    from customer_activity
)
select
    a.total_count,
    r.repeat_count,
    round(1 - (r.repeat_count * 1.0 / a.total_count), 4) as churn_rate 
from all_customers a
cross join repeat_customers r
