select f.*
from {{ ref('Fact_Orders') }} f
left join {{ ref('Dim_Customer') }} d
    on f.customer_id = d.customer_id
where d.customer_id is null