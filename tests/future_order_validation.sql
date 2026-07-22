select *
from {{ ref('Fact_Orders') }}
where order_date > current_date