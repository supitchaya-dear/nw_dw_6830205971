select
    id as suppliers-id,
    company as suppliers_company,
    city,
    state_province,
    country_region
from {{source('raw', 'suppliers')
        }
}