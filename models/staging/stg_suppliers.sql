select
    id as suppliers_id,
    company as suppliers_cqmpany,
    city,
    state_province,
    country_region
from {{ source('raw', 'suppliers') 
      }
}