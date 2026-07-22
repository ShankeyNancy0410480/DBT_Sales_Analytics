select *
from {{ ref('Dim_Products') }}
where price <= 0