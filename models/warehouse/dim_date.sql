select
    row_number() over (order by date_id) as customer_key,
    
from {{ ref('stg_customers') }}