{{
    config(
        materialized='incremental',
        schema='SALESCORE',
        alias='DIM_PRODUCTS',
        incremental_strategy='merge',
        unique_key='product_id',
        tags=['silver','dimension']
    )
}}

select

    product_id,

    product_name,

    category,

    price,

    modified_date,

    md5(
        coalesce(cast(product_id as varchar),'')
    ) as product_sk,

    {{ generate_audit_columns() }}

from {{ ref('stg_products') }}

{% if is_incremental() %}

where modified_date >
(
    select coalesce(
        max(modified_date),
        '1900-01-01'::timestamp
    )
    from {{ this }}
)

{% endif %}