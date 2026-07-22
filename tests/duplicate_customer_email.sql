select
    email,
    count(*) as record_count
from {{ ref('Dim_Customer') }}
group by email
having count(*) > 1