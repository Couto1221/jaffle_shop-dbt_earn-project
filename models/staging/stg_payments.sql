select
    id as payment_id,
    order_id,
    payment_method,
    status,
    amount,
    created
from {{source ('raw','payments')}}