select *
from {{ ref('Dim_Customer') }}
where status = 'ACTIVE'
and is_active = false
