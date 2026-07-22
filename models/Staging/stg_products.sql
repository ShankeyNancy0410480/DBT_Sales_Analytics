{{
    config(
        materialized='table',
        schema='STAGING',
        alias='STG_PRODUCTS',
        tags=['staging', 'products']
    )
}}

with products as (

    select
        product_id,
        product_name,
        category,
        price,
        modified_date
    from {{ source('prestage', 'PRODUCTS') }}

),

final as (

    select

        product_id,

        trim(product_name) as product_name,

        upper(trim(category)) as category,

        price,

        modified_date

    from products

)

select *
from final