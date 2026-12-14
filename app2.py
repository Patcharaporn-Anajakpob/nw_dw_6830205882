import streamlit as st
import pandas as pd
import duckdb
from pathlib import Path

# st.title("Hello World: This is my first streamlit app: :red[Miss Patcharaporn Anajakpob ID 683020588-2]")
st.markdown(
	'<h1>Hello World: This is my first streamlit app: '
	'<span style="color: #ec4899;">Miss Patcharaporn Anajakpob ID 683020588-2</span>'
	'</h1>',
	unsafe_allow_html=True,
)

DB_PATH = Path(__file__).resolve().parent / "northwind_dw.duckdb"
SCHEMA_NAMES = {
    "raw": "raw",
    "main_staging": "staging",
    "main_warehouse": "warehouse",
}


def quote_identifier(name: str) -> str:
    return '"' + name.replace('"', '""') + '"'


def load_tables() -> list[dict[str, object]]:
    con = duckdb.connect(str(DB_PATH), read_only=True)
    try:
        rows = con.execute(
            """
                 SELECT t.table_schema, t.table_name, t.table_type,
                     (
                      SELECT COUNT(*)
                      FROM information_schema.columns c
                      WHERE c.table_catalog = t.table_catalog
                        AND c.table_schema = t.table_schema
                        AND c.table_name = t.table_name
                     ) AS column_count
            FROM information_schema.tables t
            WHERE t.table_schema IN ('raw', 'main_staging', 'main_warehouse')
              AND NOT (
                  t.table_schema = 'main_warehouse'
                  AND t.table_name = 'dim_shipperP'
              )
            ORDER BY
                CASE t.table_schema
                    WHEN 'raw' THEN 1
                    WHEN 'main_staging' THEN 2
                    ELSE 3
                END,
                t.table_name
            """
        ).fetchall()

        tables = []
        for schema, table, table_type, column_count in rows:
            full_name = f"{quote_identifier(schema)}.{quote_identifier(table)}"
            row_count = con.execute(
                f"SELECT COUNT(*) FROM {full_name}"
            ).fetchone()[0]
            tables.append(
                {
                    "schema": SCHEMA_NAMES[schema],
                    "table": table,
                    "type": table_type,
                    "rows": row_count,
                    "columns": column_count,
                }
            )
        return tables
    finally:
        con.close()


tables = load_tables()

st.subheader("ตารางในคลังข้อมูล")
col1, col2, col3, col4 = st.columns(4)
counts = {
    schema: sum(row["schema"] == schema for row in tables)
    for schema in ("raw", "staging", "warehouse")
}
col1.metric("raw", counts["raw"])
col2.metric("staging", counts["staging"])
col3.metric("warehouse", counts["warehouse"])
col4.metric("ทั้งหมด", len(tables))

st.table(pd.DataFrame(tables))