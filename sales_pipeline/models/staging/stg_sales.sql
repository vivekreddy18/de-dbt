SELECT order_id, customer_name, product, quantity,
unit_price as price_per_unit, 
CAST(order_date AS DATE) as order_date, 
(quantity * unit_price) AS total_price, 
COALESCE(customer_email, 'unknown@email.com') as customer_email, 
COALESCE(region, 'Unknown') as region
from {{ ref('sales') }}