-- ส่วนลดอยู่ระหว่าง 0 ถึง 1
select ouurce_system, order-id, discount
from {{ ref('fact-sales') }}
where discount < 0
or discount > 1