-- ============================================================================
-- 01_schema_and_tables.sql
-- PostgreSQL Schema & Table DDL for Tableau Sample - Superstore
-- Database: Company DB | Schema: sales_schema
-- ============================================================================

CREATE SCHEMA IF NOT EXISTS sales_schema;

-- 1. Regional Managers Lookup Table (4 rows)
DROP TABLE IF EXISTS sales_schema."People" CASCADE;
CREATE TABLE sales_schema."People" (
    "Regional Manager" VARCHAR(100) NOT NULL,
    "Region"           VARCHAR(50)  PRIMARY KEY
);

-- 2. Returned Orders Lookup Table (296 unique returned orders)
DROP TABLE IF EXISTS sales_schema."Returns" CASCADE;
CREATE TABLE sales_schema."Returns" (
    "Returned" VARCHAR(10) NOT NULL,
    "Order ID" VARCHAR(30) PRIMARY KEY
);

-- 3. Line-Item Orders Fact Table (10,194 rows)
DROP TABLE IF EXISTS sales_schema."Orders" CASCADE;
CREATE TABLE sales_schema."Orders" (
    "Row ID"         BIGINT PRIMARY KEY,
    "Order ID"       VARCHAR(30)      NOT NULL,
    "Order Date"     TIMESTAMP        NOT NULL,
    "Ship Date"      TIMESTAMP        NOT NULL,
    "Ship Mode"      VARCHAR(50)      NOT NULL,
    "Customer ID"    VARCHAR(30)      NOT NULL,
    "Customer Name"  VARCHAR(150)     NOT NULL,
    "Segment"        VARCHAR(50)      NOT NULL,
    "Country/Region" VARCHAR(100)     NOT NULL,
    "City"           VARCHAR(100)     NOT NULL,
    "State/Province" VARCHAR(100)     NOT NULL,
    "Postal Code"    VARCHAR(20),
    "Region"         VARCHAR(50)      NOT NULL REFERENCES sales_schema."People"("Region"),
    "Product ID"     VARCHAR(30)      NOT NULL,
    "Category"       VARCHAR(50)      NOT NULL,
    "Sub-Category"   VARCHAR(50)      NOT NULL,
    "Product Name"   VARCHAR(300)     NOT NULL,
    "Sales"          DOUBLE PRECISION NOT NULL,
    "Quantity"       BIGINT           NOT NULL,
    "Discount"       DOUBLE PRECISION NOT NULL,
    "Profit"         DOUBLE PRECISION NOT NULL
);

-- Performance indexes for Superset interactive filtering & joins
CREATE INDEX IF NOT EXISTS idx_orders_order_date     ON sales_schema."Orders" ("Order Date");
CREATE INDEX IF NOT EXISTS idx_orders_order_id       ON sales_schema."Orders" ("Order ID");
CREATE INDEX IF NOT EXISTS idx_orders_region         ON sales_schema."Orders" ("Region");
CREATE INDEX IF NOT EXISTS idx_orders_category       ON sales_schema."Orders" ("Category", "Sub-Category");
CREATE INDEX IF NOT EXISTS idx_orders_segment        ON sales_schema."Orders" ("Segment");
CREATE INDEX IF NOT EXISTS idx_orders_state          ON sales_schema."Orders" ("Country/Region", "State/Province");
