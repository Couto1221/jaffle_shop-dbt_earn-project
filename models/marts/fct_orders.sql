{{ config(materialized='table') }}

with orders as (
    select *
    from {{ ref('stg_orders') }}
),
payments as (
    select
        order_id,
        sum(amount) as total_amount
    from {{ ref('stg_payments') }}
    group by order_id
),
final as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.status,
        coalesce(p.total_amount, 0) as total_amount
    from orders o
    left join payments p
        on o.order_id = p.order_id
)
select * from final