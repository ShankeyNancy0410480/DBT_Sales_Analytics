{{
    config(
        materialized='incremental',
        schema='SALESMARTS',
        alias='MART_SALES',
        incremental_strategy='merge',
        unique_key='order_id',
        on_schema_change='sync_all_columns',
        tags=['gold','sales']
    )
}}

with sales_data as (

    select

        f.order_id,
        f.order_date,

        c.customer_sk,
        c.customer_id,
        c.customer_name,
        c.country,
        c.region,
        c.status,

        p.product_sk,
        p.product_id,
        p.product_name,
        p.category,
        p.price,

        f.quantity,
        f.sales_amount,

        f.load_ts

    from {{ ref('Fact_Orders') }} f

    inner join {{ ref('Dim_Customer') }} c
        on f.customer_sk = c.customer_sk

    inner join {{ ref('Dim_Products') }} p
        on f.product_sk = p.product_sk

    {% if is_incremental() %}

    where f.load_ts >
    (
        select coalesce(
            max(load_ts),
            '1900-01-01'::timestamp
        )
        from {{ this }}
    )

    {% endif %}

)

select

    order_id,
    order_date,

    customer_sk,
    customer_id,
    customer_name,
    country,
    region,
    status,

    product_sk,
    product_id,
    product_name,
    category,

    quantity,
    price,

    sales_amount,

    quantity * price as gross_sales_amount,

    load_ts

from sales_data