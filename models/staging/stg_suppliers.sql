select
    id as supplier_id,
    company,
    city,
    state_province,
    country_region
from {{ source('raw', 'suppliers') }}