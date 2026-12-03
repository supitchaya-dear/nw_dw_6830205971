select distinct
    id as product_id,                      
    product_code,                            
    product_name,                              
    description,
    cast(split_part(supplier_ids, ';', 1) as integer) as supplier_id,                             
    standard_cost,                                  
    list_price,                         
    reorder_level,                              
    target_level,                                
    quantity_per_unit,
    cast(discontinued as boolean) as discontinued,                                                          
    minimum_reorder_quantity,
    replace(category, '`dl_northwind`.`products`', 'Diary product') as category,                                
    attachments
from {{ source('raw', 'products') }}