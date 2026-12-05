# 1. Data Pipeline: Tableau Superstore → PostgreSQL → Apache Superset

This guide walks through taking the raw **Sample - Superstore** dataset from Tableau, modeling it cleanly inside **PostgreSQL**, connecting PostgreSQL to **Apache Superset**, and creating a zero-fan-out **Virtual Dataset** semantic layer.

---

## Step 1: Understand the Raw Tableau Workbook
Tableau's `Sample - Superstore.xlsx` workbook consists of three separate relational sheets:
1. **`Orders`** (`10,194` rows): Line-item retail transactions (`2023-01-03` to `2026-12-30`) containing customer, geography, shipping, product hierarchy, revenue (`Sales`), volume (`Quantity`), pricing (`Discount`), and net margin (`Profit`).
2. **`People`** (`4` rows): Maps each geographic `Region` (`West`, `East`, `Central`, `South`) to its accountable `Regional Manager` (`Sadie Pawthorne`, `Chuck Magee`, `Roxanne Rodriguez`, `Fred Suzuki`).
3. **`Returns`** (`296` unique orders): Flags returned orders (`Returned = 'Yes'`) at the `Order ID` grain.

> **Critical Data Engineering Watchout (Preventing Join Fan-Out):**
> Some distributions of Tableau's `Sample - Superstore` workbook repeat `Order ID` rows inside the `Returns` sheet. If you `LEFT JOIN` `Orders` to an un-deduplicated `Returns` table on `"Order ID"`, line items multiply and inflate `Sales` and `Profit`! Both our Python ETL script ([`load_superstore_to_postgres.py`](../etl/load_superstore_to_postgres.py)) and our PostgreSQL `PRIMARY KEY ("Order ID")` constraint ([`01_schema_and_tables.sql`](../sql/01_schema_and_tables.sql)) enforce strict `1:1` lookup uniqueness.

---

## Step 2: Load Superstore into PostgreSQL

1. **Install Python dependencies:**
   ```bash
   pip install -r requirements.txt
   ```
2. **Configure environment variables:**
   Copy `.env.example` to `.env` and set your PostgreSQL connection details:
   ```ini
   PG_HOST=localhost
   PG_PORT=5432
   PG_DATABASE=company_db
   PG_USER=postgres
   PG_PASSWORD=your_password_here
   PG_SCHEMA=sales_schema
   SUPERSTORE_FILE_PATH=./data/Sample - Superstore.xlsx
   ```
3. **Run the ETL loader:**
   ```bash
   python project/etl/load_superstore_to_postgres.py
   ```
   The script executes [`01_schema_and_tables.sql`](../sql/01_schema_and_tables.sql), loads `"People"`, `"Returns"`, and `"Orders"`, builds B-tree indexes on `"Order Date"`, `"Order ID"`, `"Region"`, `"Category"`, `"Segment"`, and `"State/Province"`, and runs an automated post-load reconciliation check confirming:
   - **`10,194`** joined rows (`0` fan-out)
   - **`5,111`** distinct orders
   - **`$2,326,534.35`** total revenue | **`$292,296.81`** net profit (**`12.56%`** margin)

---

## Step 3: Connect PostgreSQL to Apache Superset

1. Open Apache Superset (`http://localhost:8088`) and sign in.
2. In the top-right navigation bar, click **`Settings` → `Database Connections`** → click **`+ Database`**.
3. Under **Supported Databases**, select **`PostgreSQL`**.
4. Enter your connection parameters (or SQLAlchemy URI):
   - **Display Name:** `Company DB`
   - **SQLAlchemy URI:**
     ```text
     postgresql+psycopg2://<PG_USER>:<PG_PASSWORD>@<host.docker.internal_or_localhost>:5432/company_db
     ```
     *(Tip: If Superset runs inside Docker while PostgreSQL runs on your host machine, use `host.docker.internal` instead of `localhost`.)*
5. Click **`Test Connection`** → verify the *"Connection looks good!"* toast → click **`Connect`**.

---

## Step 4: Create the `sales_schema.Superstore` Virtual Dataset

Instead of joining tables repeatedly in every chart or materializing redundant tables, we define a clean **Superset Virtual Dataset** in SQL Lab:

1. In the top navigation bar, click **`SQL` → `SQL Lab`**.
2. On the left sidebar, select:
   - **Database:** `Company DB`
   - **Schema:** `sales_schema`
3. Paste the Virtual Dataset query from [`02_superset_virtual_dataset.sql`](../sql/02_superset_virtual_dataset.sql):
   ```sql
   SELECT
       o.*,
       p."Regional Manager",
       CASE
           WHEN r."Returned" IS NOT NULL THEN 'Yes'
           ELSE 'No'
       END AS "Returned"
   FROM sales_schema."Orders" o
   LEFT JOIN sales_schema."People" p
       ON o."Region" = p."Region"
   LEFT JOIN sales_schema."Returns" r
       ON o."Order ID" = r."Order ID"
   ```
4. Click **`Run`** to preview results, then click the dropdown arrow next to **`Save`** → click **`Save dataset`**.
5. Select **`Save as new`**, enter **`Superstore`**, and click **`Save & Explore`**.
6. Your **`sales_schema.Superstore`** dataset (`23` columns, default temporal column `Order Date`) is now ready for all charts and dashboards!
