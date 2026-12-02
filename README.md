# **Command lines**

- Create python env. with the name: .venv
`python -m venv .venv`

# **ทำทุกครั้งหลังเข้า**
``` python
python -m venv .venv #ถ้ามีแล้วไม่ต้องรัน
source .venv/bin/activate
python install -r requirements.txt
python scripts/data_extract.py

print('Hello World')
```
# **ทำทุกครั้งหลังเข้า**

``` python
dbt run #รันทั้งหมด
dbt run --select _xxx #รันเฉพาะไฟล์ xxx
python scripts/query.py "SELECT COUNT(*) AS total_rows FROM main_staging.stg_xxx" #ดูแถวในไฟล์ stg_xxx
```

# **การดึงข้อมูล**
โหลดข้อมูลลงเครื่อง แล้วดึงลงมาที่ไฟล์ได้เลย