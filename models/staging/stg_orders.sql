select
    cast(orderid as bigint) as order_id,
    cast(itemid as string) as item_id,
    cast(itemname as string) as item_name,
    cast(customerid as string) as customer_id,
    cast(customername as string) as customer_name,
    cast(city as string) as city,
    cast(state as string) as state,
    cast(amount as double) as amount,
    cast(date as date) as order_date
from {{ source("raw", "orders") }}
