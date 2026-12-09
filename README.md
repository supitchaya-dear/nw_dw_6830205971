# **Command Lines**

- Create python env. with the name: .venv
`python -m venv .venv`

``` python
# Run these every time for CODESPACES
python -m venv .venv # create python env.
source .venv/bin/activate # activate python env
pip install -r requirement.txt #
python scripts/date_extract.py

print('Hello World')
```

# ชั้น Staging
``` python
select
    id as xxx_id,
from {{ source('raw', 'xxxs') }}

- python scripts/query.py "DESCRIBE raw.xxxs" # ต้องการหาข้อมูลใส่ใน staging ต่างๆ
- dbt debug
- dbt run
- python scripts/query.py "SELECT table_name, table_type FROM information_schema.tables WHERE table_schema = 'main_staging' ORDER BY table_name" # ตรวจสอบว่าที่ run เข้าในฐานข้อมูล staging หรือยัง
# **อย่าลืมเพิ่มค่าข้อมูลใน _source.yml**
```

# ชั้น Warehouse
``` python
select
    row_number() over (order by xxx_id) as xxx_key,
    current_timestamp as insertion_timestamp
from {{ ref('stg_xxxs') }}

 - python scripts/query.py "DESCRIBE raw.xxxs" # ต้องการหาข้อมูลใส่ใน staging ต่างๆ
- dbt debug
- dbt run --select dim_xxx
- python scripts/query.py "SELECT table_name, table_type FROM information_schema.tables WHERE table_schema = 'main_warehouse' ORDER BY table_name" # ตรวจสอบว่าที่ run เข้าในฐานข้อมูล warehouse หรือยัง
# **อย่าลืมเพิ่มค่าข้อมูลใน _warehouse.yml**
```

``` python
dbt debug
dbt run
dbt test
```