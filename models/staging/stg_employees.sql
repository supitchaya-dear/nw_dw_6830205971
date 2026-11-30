select
    id as employees_id,
    business_phone,                         
    home_phone,                       
    mobile_phone,                         
    fax_number,                            
    address,                               
    city,                                   
    state_province,                        
    zip_postal_code,                       
    country_region,                      
    web_page,                               
    notes           
from {{ source('raw', 'employees') }}