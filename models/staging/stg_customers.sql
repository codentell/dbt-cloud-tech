select
    customer_id,
    customer_name,
    city,
    state,
    order_date,
    row_number() over (
      partition by customer_id order by order_date desc
    ) as rn
  from {{ ref('stg_orders') }}
  where customer_id is not null