-- ============================================================================
-- 03_eda_and_kpi_validation.sql
-- Exploratory Data Analysis & Ground-Truth KPI Reconciliation Queries
-- Run in Superset SQL Lab or psql to verify every number on the dashboard.
-- ============================================================================

WITH superstore AS (
    SELECT
        o.*,
        p."Regional Manager",
        CASE WHEN r."Returned" IS NOT NULL THEN 'Yes' ELSE 'No' END AS "Returned"
    FROM sales_schema."Orders" o
    LEFT JOIN sales_schema."People" p ON o."Region" = p."Region"
    LEFT JOIN sales_schema."Returns" r ON o."Order ID" = r."Order ID"
)

-- 1. Executive Headline KPIs (Expected: 10,194 rows | 5,111 orders | $2,326,534.35 sales | $292,296.81 profit | 12.56% margin | $455.20 AOV | 5.79% returns)
SELECT
    COUNT(*)                                                                 AS total_line_items,
    COUNT(DISTINCT "Order ID")                                               AS total_orders,
    COUNT(DISTINCT "Customer ID")                                            AS distinct_customers,
    COUNT(DISTINCT "Product ID")                                             AS distinct_products,
    MIN("Order Date")::DATE                                                  AS min_order_date,
    MAX("Order Date")::DATE                                                  AS max_order_date,
    ROUND(SUM("Sales")::NUMERIC, 2)                                          AS total_revenue,
    ROUND(SUM("Profit")::NUMERIC, 2)                                         AS net_profit,
    ROUND((SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::NUMERIC, 2)       AS profit_margin_pct,
    SUM("Quantity")                                                          AS total_units_sold,
    ROUND((AVG("Discount") * 100)::NUMERIC, 2)                               AS avg_discount_pct,
    ROUND((SUM("Sales") / NULLIF(COUNT(DISTINCT "Order ID"), 0))::NUMERIC, 2) AS avg_order_value,
    ROUND((
        COUNT(DISTINCT CASE WHEN "Returned" = 'Yes' THEN "Order ID" END)::NUMERIC
        / NULLIF(COUNT(DISTINCT "Order ID"), 0) * 100
    ), 2)                                                                    AS order_return_rate_pct
FROM superstore;


-- 2. Annual Growth & YoY Trajectory (2023–2026)
WITH superstore AS (
    SELECT o.*, p."Regional Manager",
           CASE WHEN r."Returned" IS NOT NULL THEN 'Yes' ELSE 'No' END AS "Returned"
    FROM sales_schema."Orders" o
    LEFT JOIN sales_schema."People" p ON o."Region" = p."Region"
    LEFT JOIN sales_schema."Returns" r ON o."Order ID" = r."Order ID"
)
SELECT
    EXTRACT(YEAR FROM "Order Date")::INT                                     AS order_year,
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Sales")::NUMERIC, 2)                                          AS revenue,
    ROUND(SUM("Profit")::NUMERIC, 2)                                         AS net_profit,
    ROUND((SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::NUMERIC, 2)       AS margin_pct,
    ROUND((
        COUNT(DISTINCT CASE WHEN "Returned" = 'Yes' THEN "Order ID" END)::NUMERIC
        / NULLIF(COUNT(DISTINCT "Order ID"), 0) * 100
    ), 2)                                                                    AS return_rate_pct
FROM superstore
GROUP BY 1
ORDER BY 1;


-- 3. The 20% Discount Profitability Cliff
WITH superstore AS (
    SELECT o.* FROM sales_schema."Orders" o
)
SELECT
    CASE
        WHEN "Discount" = 0    THEN '1. 0%'
        WHEN "Discount" <= 0.1 THEN '2. 1-10%'
        WHEN "Discount" <= 0.2 THEN '3. 11-20%'
        WHEN "Discount" <= 0.3 THEN '4. 21-30%'
        WHEN "Discount" <= 0.5 THEN '5. 31-50%'
        ELSE '6. >50%'
    END                                                                      AS discount_tier,
    COUNT(*)                                                                 AS line_items,
    ROUND(SUM("Sales")::NUMERIC, 2)                                          AS revenue,
    ROUND(SUM("Profit")::NUMERIC, 2)                                         AS net_profit,
    ROUND((SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::NUMERIC, 2)       AS margin_pct
FROM superstore
GROUP BY 1
ORDER BY 1;


-- 4. Regional Manager Accountability & Return Risk
WITH superstore AS (
    SELECT o.*, p."Regional Manager",
           CASE WHEN r."Returned" IS NOT NULL THEN 'Yes' ELSE 'No' END AS "Returned"
    FROM sales_schema."Orders" o
    LEFT JOIN sales_schema."People" p ON o."Region" = p."Region"
    LEFT JOIN sales_schema."Returns" r ON o."Order ID" = r."Order ID"
)
SELECT
    "Region",
    "Regional Manager",
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Sales")::NUMERIC, 2)                                          AS revenue,
    ROUND(SUM("Profit")::NUMERIC, 2)                                         AS net_profit,
    ROUND((SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::NUMERIC, 2)       AS margin_pct,
    ROUND((AVG("Discount") * 100)::NUMERIC, 2)                               AS avg_discount_pct,
    ROUND((
        COUNT(DISTINCT CASE WHEN "Returned" = 'Yes' THEN "Order ID" END)::NUMERIC
        / NULLIF(COUNT(DISTINCT "Order ID"), 0) * 100
    ), 2)                                                                    AS return_rate_pct
FROM superstore
GROUP BY 1, 2
ORDER BY revenue DESC;


-- 5. Top 15 Loss-Making Products Watchlist
SELECT
    "Product Name",
    "Category",
    "Sub-Category",
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Sales")::NUMERIC, 2)                                          AS sales,
    ROUND((AVG("Discount") * 100)::NUMERIC, 1)                               AS avg_discount_pct,
    ROUND(SUM("Profit")::NUMERIC, 2)                                         AS net_profit,
    ROUND((SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::NUMERIC, 1)       AS margin_pct
FROM sales_schema."Orders"
GROUP BY 1, 2, 3
ORDER BY net_profit ASC
LIMIT 15;
