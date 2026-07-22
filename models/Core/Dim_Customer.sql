{{
    config(
        materialized='incremental',
        schema='SALESCORE',
        alias='DIM_CUSTOMERS',
        incremental_strategy='merge',
        unique_key='customer_id',
        cluster_by=['country'],
        tags=['silver','dimension']
    )
}}

with customer_data as (

    select
        customer_id,
        customer_name,
        email,
        country,
        country_code,
        region,
        status,
        status_description,
        is_active,
        modified_date

    from {{ ref('stg_customers') }}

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

)

select

    md5(coalesce(cast(customer_id as varchar), '')) as customer_sk,

    customer_id,
    customer_name,
    email,

    country,
    country_code,
    region,

    status,
    status_description,
    is_active,

    modified_date,

    {{ generate_audit_columns() }}

from customer_data