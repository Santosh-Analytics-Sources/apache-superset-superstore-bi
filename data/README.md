# Dataset Instructions (`Sample - Superstore`)

To keep this repository lightweight, raw data files (`*.xlsx`, `*.xls`, `*.csv`) are excluded via `.gitignore`.

## How to Obtain the Dataset
1. Open **Tableau Desktop** (or download Tableau's public **Sample - Superstore** workbook `.xls` / `.xlsx`), which contains three sheets:
   - **`Orders`** (`10,194` rows — line-item transactions from `2023-01-03` to `2026-12-30`)
   - **`People`** (`4` rows — `Region` to `Regional Manager` mapping)
   - **`Returns`** (`296` unique returned `Order ID` records; note that raw Tableau workbooks sometimes contain duplicate rows in the `Returns` tab, which the ETL script deduplicates automatically so the `LEFT JOIN` stays strictly `1:1`)
2. Place the workbook in this directory as:
   ```text
   data/Sample - Superstore.xlsx
   ```
3. Run the ETL loader from the repository root:
   ```bash
   python project/etl/load_superstore_to_postgres.py
   ```
