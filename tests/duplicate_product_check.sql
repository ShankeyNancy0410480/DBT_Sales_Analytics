select
    product_name,
    category,
    count(*)
from {{ ref('Dim_Products') }}
group by
    product_name,
    category
having count(*) > 1