{{
    config(
        materialized = 'table',
        schema = 'STAGING',
        alias = 'STG_ORDERS',
        tags = ['staging', 'orders']
    )
}}

with orders as (

    select *

    from {{ source('prestage', 'ORDERS') }}

),

final as (

    select

        order_id,

        customer_id,

        product_id,

        order_date,

        quantity,

        sales_amount,

        load_ts

    from orders

)

select *
from final