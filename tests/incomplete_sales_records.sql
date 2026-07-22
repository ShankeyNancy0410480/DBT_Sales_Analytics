select *
from {{ ref('mart_Sales') }}
where customer_name is null
   or product_name is null