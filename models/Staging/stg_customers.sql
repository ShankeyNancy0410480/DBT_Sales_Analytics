{{
    config(
        materialized='table',
        schema='STAGING',
        alias='STG_CUSTOMERS',
        tags=['staging','customers']
    )
}}

select

    c.customer_id,

    trim(c.customer_name) as customer_name,

    lower(trim(c.email)) as email,

    upper(trim(c.country)) as country,

    cm.country_code,

    cm.region,

    upper(trim(c.status)) as status,

    cs.status_description,

    cs.is_active,

    c.modified_date

from {{ source('prestage', 'CUSTOMERS') }} c

left join {{ ref('country_mapping') }} cm
    on upper(trim(c.country)) = upper(trim(cm.country))

left join {{ ref('customer_status') }} cs
    on upper(trim(c.status)) = upper(trim(cs.status))
