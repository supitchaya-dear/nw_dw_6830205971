select
    id as product_id,                      
    product_code,                            
    product_name,                              
    description,
    suppliers_ids,
    cast(split_part(suppliers_ids, ';', 1) as integer) as suppliers_id,                             
    standard_cost,                                  
    list_price,                         
    reorder_level,                              
    target_level,                                
    quantity_per_unit,
    cast(discontinued as boolean) as discontinued,                        
    discontinued,                                   
    minimum_reorder_quantity,
    peplace(category, 'dl_northwind'.'products', 'Diary product') as category,                                      
    attachments
from {{ source('raw', 'products') }}