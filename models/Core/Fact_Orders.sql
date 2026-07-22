{{
    config(
        materialized='incremental',
        schema='SALESCORE',
        alias='FACT_ORDERS',
        incremental_strategy='merge',
        unique_key='order_id',
        tags=['silver','fact']
    )
}}

select

    o.order_id,

    o.customer_id,
    o.product_id,

    c.customer_sk,

    p.product_sk,

    o.order_date,

    o.quantity,

    o.sales_amount,

    o.load_ts

    

from {{ ref('stg_orders') }} o

left join {{ ref('Dim_Customer') }} c
       on o.customer_id = c.customer_id

left join {{ ref('Dim_Products') }} p
       on o.product_id = p.product_id

{% if is_incremental() %}

where o.load_ts >
(
    select coalesce(
        max(load_ts),
        '1900-01-01'::timestamp
    )
    from {{ this }}
)

{% endif %}