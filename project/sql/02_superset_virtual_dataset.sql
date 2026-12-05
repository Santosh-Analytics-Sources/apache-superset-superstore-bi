-- ============================================================================
-- 02_superset_virtual_dataset.sql
-- Exact SQL saved in Apache Superset SQL Lab as Virtual Dataset:
--   Database: Company DB
--   Schema:   sales_schema
--   Dataset:  Superstore
-- ============================================================================

-- 1. Core Virtual Dataset Query (10,194 rows, 23 columns, 0 join fan-out)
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
    ON o."Order ID" = r."Order ID";


-- ============================================================================
-- 2. Reusable Custom SQL Expressions Used Inside Superset Chart Builder
-- ============================================================================

-- A. Revenue-Weighted Profit Margin % (Custom SQL Metric)
-- SUM("Profit") / NULLIF(SUM("Sales"), 0)

-- B. Distinct Order Count (Custom SQL Metric)
-- COUNT(DISTINCT "Order ID")

-- C. Order-Level Return Rate % (Custom SQL Metric)
-- COUNT(DISTINCT CASE WHEN "Returned" = 'Yes' THEN "Order ID" END) * 1.0
--   / NULLIF(COUNT(DISTINCT "Order ID"), 0)

-- D. Chronological Quarter Label ('23 Q1 .. '26 Q4) (Custom SQL Dimension)
-- '''' || TO_CHAR("Order Date", 'YY') || ' Q' || EXTRACT(QUARTER FROM "Order Date")

-- E. Discount Tier Buckets (Custom SQL Dimension)
-- CASE
--   WHEN "Discount" = 0    THEN '1. 0%'
--   WHEN "Discount" <= 0.1 THEN '2. 1-10%'
--   WHEN "Discount" <= 0.2 THEN '3. 11-20%'
--   WHEN "Discount" <= 0.3 THEN '4. 21-30%'
--   WHEN "Discount" <= 0.5 THEN '5. 31-50%'
--   ELSE '6. >50%'
-- END

-- F. US State Name -> ISO 3166-2 Subdivision Code for Superset Country Map (USA)
-- CASE "State/Province"
--   WHEN 'Alabama' THEN 'US-AL'
--   WHEN 'Alaska' THEN 'US-AK'
--   WHEN 'Arizona' THEN 'US-AZ'
--   WHEN 'Arkansas' THEN 'US-AR'
--   WHEN 'California' THEN 'US-CA'
--   WHEN 'Colorado' THEN 'US-CO'
--   WHEN 'Connecticut' THEN 'US-CT'
--   WHEN 'Delaware' THEN 'US-DE'
--   WHEN 'District of Columbia' THEN 'US-DC'
--   WHEN 'Florida' THEN 'US-FL'
--   WHEN 'Georgia' THEN 'US-GA'
--   WHEN 'Hawaii' THEN 'US-HI'
--   WHEN 'Idaho' THEN 'US-ID'
--   WHEN 'Illinois' THEN 'US-IL'
--   WHEN 'Indiana' THEN 'US-IN'
--   WHEN 'Iowa' THEN 'US-IA'
--   WHEN 'Kansas' THEN 'US-KS'
--   WHEN 'Kentucky' THEN 'US-KY'
--   WHEN 'Louisiana' THEN 'US-LA'
--   WHEN 'Maine' THEN 'US-ME'
--   WHEN 'Maryland' THEN 'US-MD'
--   WHEN 'Massachusetts' THEN 'US-MA'
--   WHEN 'Michigan' THEN 'US-MI'
--   WHEN 'Minnesota' THEN 'US-MN'
--   WHEN 'Mississippi' THEN 'US-MS'
--   WHEN 'Missouri' THEN 'US-MO'
--   WHEN 'Montana' THEN 'US-MT'
--   WHEN 'Nebraska' THEN 'US-NE'
--   WHEN 'Nevada' THEN 'US-NV'
--   WHEN 'New Hampshire' THEN 'US-NH'
--   WHEN 'New Jersey' THEN 'US-NJ'
--   WHEN 'New Mexico' THEN 'US-NM'
--   WHEN 'New York' THEN 'US-NY'
--   WHEN 'North Carolina' THEN 'US-NC'
--   WHEN 'North Dakota' THEN 'US-ND'
--   WHEN 'Ohio' THEN 'US-OH'
--   WHEN 'Oklahoma' THEN 'US-OK'
--   WHEN 'Oregon' THEN 'US-OR'
--   WHEN 'Pennsylvania' THEN 'US-PA'
--   WHEN 'Rhode Island' THEN 'US-RI'
--   WHEN 'South Carolina' THEN 'US-SC'
--   WHEN 'South Dakota' THEN 'US-SD'
--   WHEN 'Tennessee' THEN 'US-TN'
--   WHEN 'Texas' THEN 'US-TX'
--   WHEN 'Utah' THEN 'US-UT'
--   WHEN 'Vermont' THEN 'US-VT'
--   WHEN 'Virginia' THEN 'US-VA'
--   WHEN 'Washington' THEN 'US-WA'
--   WHEN 'West Virginia' THEN 'US-WV'
--   WHEN 'Wisconsin' THEN 'US-WI'
--   WHEN 'Wyoming' THEN 'US-WY'
-- END
