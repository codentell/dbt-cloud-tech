select
  order_id,
  item_id,
  customer_id,
  amount,
  order_date
from {{ ref('stg_orders') }}
where order_id is not null