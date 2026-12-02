# **Command lines**

- Create python env. with the name: .venv
`python -m venv .venv`

# **ทำทุกครั้งหลังเข้า**

``` python
python -m venv .venv #ถ้ามีแล้วไม่ต้องรัน
source .venv/bin/activate
python install -r requirements.txt 
    #python -m pip install duckdb
python scripts/data_extract.py

print('Hello World')
```
# **การดึงข้อมูล**
โหลดข้อมูลลงเครื่อง แล้วดึงลงมาที่ไฟล์ได้เลย