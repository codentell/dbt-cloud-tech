select distinct
  item_id,
  item_name
from {{ ref('stg_orders') }}
where item_id is not null and item_name is not null