select *
from {{ ref('Fact_Orders') }}
where quantity <= 0