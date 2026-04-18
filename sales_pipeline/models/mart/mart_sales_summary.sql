SELECT
region,
SUM(total_price) as total_revenue,
COUNT(order_id) as  total_orders,
AVG(total_price) as avg_order_value
from {{ ref('stg_sales') }} 
group by region
order by total_revenue DESC