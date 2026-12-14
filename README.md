# **Command lines**

- Create python env. with the name: .venv
`python -m venv .venv`

# **ทำทุกครั้งหลังเข้า**
``` python
python -m venv .venv #ถ้ามีแล้วไม่ต้องรัน
source .venv/bin/activate
python install -r requirements.txt #python -m pip install duckdb dbt-duckdb ,streamlit
pip install xxx
python scripts/data_extract.py

print('Hello World')
```
# **ทำทุกครั้งหลังเข้า**

``` python
dbt run #รันทั้งหมด
dbt run --select _xxx #รันเฉพาะไฟล์ xxx
python scripts/query.py "SELECT COUNT(*) AS total_rows FROM main_staging.stg_xxx" #ดูแถวในไฟล์ stg_xxx
python scripts/query.py "SELECT COUNT(*) AS total_rows FROM main_warehouse.dim_date" #ดูแถวในไฟล์ di m_xxx
```

```
การสร้างโปรเจค
# 1 project folder + Git
mkdir northwind_dw
cd northwind_dw
git init
# 2 virtual environment
python -m venv .venv
.venv\Scripts\activate # Windows
source .venv/bin/activate # macOS / Linux
# 3 libraries
pip install duckdb dbt-duckdb
# 4 check
python -c "import duckdb; print(duckdb.__version__)"
dbt --version 

การสำรวจข้อมูลไฟล์
python scripts/load_raw.py
python scripts/query.py "DESCRIBE raw.orders"
python scripts/query.py "DESCRIBE raw.legacy_orders"
python scripts/query.py "SELECT * FROM raw.products LIMIT 5"
python scripts/query.py "SELECT COUNT(*) FROM raw.orders
WHERE shipped_date IS NULL"

การสร้างโปรเดอร์เปล่าที่ต้องใช้
mkdir models macros seeds tests snapshots analyses
mkdir models/staging models/warehouse
```

## การดึงข้อมูล
โหลดข้อมูลลงเครื่อง แล้วดึงลงมาที่ไฟล์ได้เลย
ctrl+c กดให้ขึ้นบรรทัดใหม่ในเทอร์มินัล

## Project
1. สร้างกิตฮับกลุ่ม ดึงสมาชิก 
2. โหลดข้อมูลลง raw_data
3. ตกลงเงื่อนไขการแปลงข้อมูลกับสมาชิก และสร้างไฟล์ให้เป็นระบบ
4. เริ่มสร้าง models จากโคตรที่อาจารย์ให้ 