-- tests/negative_sales_amount.sql

select *
from {{ ref('Fact_Orders') }}
where sales_amount < 0