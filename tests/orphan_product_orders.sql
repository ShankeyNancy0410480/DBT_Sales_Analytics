select f.*
from {{ ref('Fact_Orders') }} f
left join {{ ref('Dim_Products') }} p
    on f.product_id = p.product_id
where p.product_id is null