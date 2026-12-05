"""
load_superstore_to_postgres.py

End-to-end ETL script to extract Tableau's 'Sample - Superstore' Excel workbook
(Orders, People, Returns sheets), enforce relational integrity and data types,
deduplicate Returns to prevent join fan-out, and load into PostgreSQL (`sales_schema`)
for Apache Superset analytics.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path
from urllib.parse import quote_plus

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text


def get_engine():
    load_dotenv()
    host = os.getenv("PG_HOST", "localhost")
    port = os.getenv("PG_PORT", "5432")
    db = os.getenv("PG_DATABASE", "company_db")
    user = os.getenv("PG_USER", "postgres")
    password = os.getenv("PG_PASSWORD", "")

    uri = f"postgresql+psycopg2://{quote_plus(user)}:{quote_plus(password)}@{host}:{port}/{db}"
    return create_engine(uri)


def load_workbook_sheets(workbook_path: Path) -> tuple[pd.DataFrame, pd.DataFrame, pd.DataFrame]:
    if not workbook_path.exists():
        raise FileNotFoundError(
            f"Superstore workbook not found at '{workbook_path}'. "
            "Place Tableau's 'Sample - Superstore.xlsx' (or .xls) in ./data/ or set SUPERSTORE_FILE_PATH in .env."
        )

    print(f"[1/4] Reading sheets from {workbook_path} ...")
    orders = pd.read_excel(workbook_path, sheet_name="Orders")
    people = pd.read_excel(workbook_path, sheet_name="People")
    returns = pd.read_excel(workbook_path, sheet_name="Returns")

    # Standardize column names across Tableau workbook versions
    people = people.rename(columns={"Person": "Regional Manager"})

    # Type enforcement & cleaning
    orders["Order Date"] = pd.to_datetime(orders["Order Date"])
    orders["Ship Date"] = pd.to_datetime(orders["Ship Date"])
    orders["Postal Code"] = orders["Postal Code"].astype("string").str.replace(r"\.0$", "", regex=True)

    # Critical BI Integrity Step: deduplicate Returns on Order ID and People on Region
    # so LEFT JOINs in Superset never multiply Order line-item rows.
    returns_raw_len = len(returns)
    returns = returns[["Returned", "Order ID"]].drop_duplicates(subset=["Order ID"]).reset_index(drop=True)
    people = people[["Regional Manager", "Region"]].drop_duplicates(subset=["Region"]).reset_index(drop=True)

    print(
        f"      Orders: {len(orders):,} rows | "
        f"People: {len(people):,} rows | "
        f"Returns: {len(returns):,} unique orders (deduplicated from {returns_raw_len:,})"
    )
    return orders, people, returns


def write_to_postgres(orders: pd.DataFrame, people: pd.DataFrame, returns: pd.DataFrame) -> None:
    schema = os.getenv("PG_SCHEMA", "sales_schema")
    engine = get_engine()
    ddl_path = Path(__file__).resolve().parent.parent / "sql" / "01_schema_and_tables.sql"

    print(f"[2/4] Initializing schema '{schema}' and tables from {ddl_path.name} ...")
    ddl_sql = ddl_path.read_text(encoding="utf-8")
    if schema != "sales_schema":
        ddl_sql = ddl_sql.replace("sales_schema", schema)

    with engine.begin() as conn:
        conn.execute(text(ddl_sql))

    print(f"[3/4] Loading tables into {schema} ...")
    # Load lookup tables first to satisfy foreign key constraints
    people.to_sql("People", engine, schema=schema, if_exists="append", index=False, method="multi")
    returns.to_sql("Returns", engine, schema=schema, if_exists="append", index=False, method="multi")
    orders.to_sql("Orders", engine, schema=schema, if_exists="append", index=False, chunksize=2000, method="multi")

    print("[4/4] Verifying post-load join integrity & KPI totals ...")
    verify_query = text(
        f"""
        SELECT
            COUNT(*) AS joined_rows,
            COUNT(DISTINCT o."Order ID") AS distinct_orders,
            ROUND(SUM(o."Sales")::NUMERIC, 2) AS total_sales,
            ROUND(SUM(o."Profit")::NUMERIC, 2) AS total_profit,
            ROUND((SUM(o."Profit") / NULLIF(SUM(o."Sales"), 0) * 100)::NUMERIC, 2) AS margin_pct
        FROM {schema}."Orders" o
        LEFT JOIN {schema}."People" p ON o."Region" = p."Region"
        LEFT JOIN {schema}."Returns" r ON o."Order ID" = r."Order ID"
        """
    )
    with engine.connect() as conn:
        row = conn.execute(verify_query).mappings().one()

    if row["joined_rows"] != len(orders):
        raise RuntimeError(
            f"Join fan-out detected! Expected {len(orders)} rows, got {row['joined_rows']}."
        )

    print(
        f"      SUCCESS -> {row['joined_rows']:,} rows | {row['distinct_orders']:,} orders | "
        f"Sales: ${row['total_sales']:,.2f} | Profit: ${row['total_profit']:,.2f} ({row['margin_pct']}%)"
    )


def main() -> int:
    load_dotenv()
    workbook = Path(os.getenv("SUPERSTORE_FILE_PATH", "./data/Sample - Superstore.xlsx"))
    try:
        orders, people, returns = load_workbook_sheets(workbook)
        write_to_postgres(orders, people, returns)
        return 0
    except Exception as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
