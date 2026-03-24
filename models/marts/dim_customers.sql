{{config(materialized='table')}}

select 
	sc.customer_id,
	sc.first_name,
	sc.last_name,
	coalesce(count(so.order_id), 0) as number_of_orders,
	min(so.order_date) as first_order_date,
	max(so.order_date) as most_recent_order_date
from {{ref('stg_customers')}} as sc
	left join {{ref('stg_orders')}} as so
	on sc.customer_id = so.customer_id
group by sc.customer_id, sc.first_name, sc.last_name