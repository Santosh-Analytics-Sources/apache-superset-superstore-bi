# 3. Executive Dashboard Chart-by-Chart Build Guide & Analytical Reasoning

This document details **every single chart** in **`Superstore Executive BI Dashboard`**, including **why** each visualization was chosen, exact **Data** and **Customize** clicks, **Custom SQL** formulas, and **ECharts JSON** options.

> **Next Step After Saving All 11 Charts:** Follow **[05 — Exact Step-by-Step Dashboard Assembly, 4-Tab Grid Layout & Native Filters Guide](./05_dashboard_assembly_and_filters_guide.md)** to create the dashboard shell, build the 4 tabs, size each chart on the 12-column grid, configure the 5 horizontal top-bar filters, lock `JSON Metadata` semantic colors, and publish the dashboard.

---

## Dashboard-Wide Design System & Semantic Color Palette
To prevent visual confusion where the same color means different metrics on different charts, we enforce a strict dashboard-wide color mapping inside **Dashboard Properties → JSON Metadata (`label_colors`)**:
- **Revenue (`Total Revenue`)**: Deep Navy (`#1F4E79`)
- **Positive Profit (`Net Profit > 0`)**: Emerald Teal (`#0D9488`)
- **Negative Profit / Loss (`Net Profit < 0`)**: Crimson Red (`#DC2626`)
- **Operating Margin (`Profit Margin %` / `Margin %`)**: Amber Gold (`#D97706`)
- **Order Volume (`Total Orders`)**: Neutral Slate (`#475569`)

**Global Top Filter Bar (`Horizontal (Top)`):**
Configured on `sales_schema.Superstore` with 5 interactive filters always visible across tabs:
1. **`Date Range`** (`Time range` on `Order Date`)
2. **`Region`** (`Value` on `Region`)
3. **`Segment`** (`Value` on `Segment`)
4. **`Category`** (`Value` on `Category`)
5. **`Returned`** (`Value` on `Returned`)

---

## Tab 1: `1. Executive Overview`

### Charts 1–4: Executive KPI Strip (`Big Number with Trendline`, 3 cols each)
- **Why `Big Number with Trendline`?** Executives need instant headline KPIs, **100% formula-driven, filter-reactive YoY deltas**, and multi-year growth trajectories aligned on one horizontal baseline.
- **Common Steps (`+ → Chart → sales_schema.Superstore → Big Number with Trendline`):**
  - **Time column:** `Order Date` | **Time Grain:** `Year` | **Aggregation Method:** `Overall value`
  - **Options (`Data` tab):** `Comparison Period Lag` = **`1`** | `Comparison suffix` = **`YoY`**
  - **Customize:** Clear `Subtitle` (`""`), set `Subheader Font Size` = **`Small`**

| Card Title | Metric SQL | Aggregation Method | D3 Format | Color | Dynamic Subheader (Unfiltered) |
|---|---|---|---|---|---|
| **`Total Revenue`** | `SUM("Sales")` | `Overall value` | `$,.0f` | `#1F4E79` | **`+21.4% YoY`** *(recalculates live with filters)* |
| **`Net Profit`** | `SUM("Profit")` | `Overall value` | `$,.0f` | `#0D9488` | **`+16.0% YoY`** *(recalculates live with filters)* |
| **`Profit Margin`** | `SUM("Profit") / NULLIF(SUM("Sales"), 0)` | **`Overall value`** | `.2%` | `#D97706` | **`-4.4% YoY`** *(recalculates live with filters)* |
| **`Total Orders`** | `COUNT(DISTINCT "Order ID")` | `Overall value` | `,d` | `#475569` | **`+28.6% YoY`** *(recalculates live with filters)* |

> **Why `Time Grain = Year` + `Comparison Period Lag = 1` + `Overall value`?**
> 1. **Dynamic Filter-Reactive YoY:** Static `Subtitle` strings never update when users slice by `Region` or `Category`, and `Month` + `Lag = 12` only compares `Dec 2026` vs. `Dec 2025`. Setting **`Time Grain = Year`** + **`Comparison Period Lag = 1`** makes Superset dynamically compute full-year YoY (`2026 vs. 2025`) for every filter combination!
> 2. **Exact Ratios & Distinct Counts:** Selecting **`Aggregation Method = Overall value`** computes the exact revenue-weighted margin (`12.56%`) and exact distinct order count (`5,111`) across any date or dimension slice.

---

### Chart 5: `Quarterly Revenue & Profit Margin Trajectory` (`Mixed Chart`, 8 cols)
- **Logical Reasoning:** Pairing top-line revenue bars with a secondary margin percentage line reveals whether Q4 holiday volume surges are bought via margin dilution or healthy operating leverage.
- **Steps to Build:**
  1. **Chart Type:** `Mixed Chart` (`mixed_timeseries`).
  2. **X-axis (`Custom SQL`, labeled `Quarter`):**
     ```sql
     '''' || TO_CHAR("Order Date", 'YY') || ' Q' || EXTRACT(QUARTER FROM "Order Date")
     ```
     *(Produces clean chronological `'23 Q1` .. `'26 Q4` labels instead of ambiguous timestamp ticks like `"2023, July… October"`.)*
  3. **Query A (Primary Y):** `SUM("Sales")` (`Total Revenue`) → `Customize Query A`: Series `Bar`, Y Axis `Primary`.
  4. **Query B (Secondary Y):** `SUM("Profit") / NULLIF(SUM("Sales"), 0)` (`Profit Margin %`) → `Customize Query B`: Series `Line`, `Smooth` + `Marker` checked, Y Axis `Secondary`.
  5. **Customize:** Primary Y format `$,.0f` (clear Currency prefix); Secondary Y format `,.1%`; `Rotate x axis label = 45°`; `X Axis Label Interval = All`; ECharts Options:
     ```json
     { "color": ["#1F4E79", "#D97706"], "legend": [{ "type": "plain", "selector": false }] }
     ```

---

### Chart 6: `Profit Margin % by Category & Segment` (`Bar Chart`, 4 cols)
- **Logical Reasoning:** A standard revenue pie chart hides profitability. Grouping `Margin %` across `Category × Segment` immediately exposes that **Furniture earns just `1.9%–3.4%` across every customer segment**, setting up Tab 2's diagnostic deep dive.
- **Steps to Build:**
  1. **Chart Type:** `Bar Chart` (`echarts_timeseries_bar`).
  2. **Data:** `X-axis` = `Category`, `Dimensions` = `Segment`, `Metrics` = Custom SQL `SUM("Profit") / NULLIF(SUM("Sales"), 0)` (`Margin %`).
  3. **Customize:** `Y Axis Format` = `,.1%`, check **`Show value`**, `X Axis Label Interval = All`, and hide `All / Inv` legend buttons via `ECharts Options`:
     ```json
     { "legend": [{ "type": "plain", "selector": false }] }
     ```

---

## Tab 2: `2. Margin Diagnostics`

### Chart 7: `Discount Cliff: Profit & Margin by Discount Tier` (`Mixed Chart`, 6 cols)
- **Logical Reasoning:** Directly proves the dashboard's #1 strategic finding — every discount tier above `20%` destroys value.
- **Steps to Build:**
  1. **Chart Type:** `Mixed Chart`.
  2. **X-axis (`Custom SQL`, labeled `Discount Tier`):**
     ```sql
     CASE
       WHEN "Discount" = 0    THEN '1. 0%'
       WHEN "Discount" <= 0.1 THEN '2. 1-10%'
       WHEN "Discount" <= 0.2 THEN '3. 11-20%'
       WHEN "Discount" <= 0.3 THEN '4. 21-30%'
       WHEN "Discount" <= 0.5 THEN '5. 31-50%'
       ELSE '6. >50%'
     END
     ```
  3. **Query A:** `SUM("Profit")` (`Net Profit`) → `Bar` on `Primary` Y.
  4. **Query B:** `SUM("Profit") / NULLIF(SUM("Sales"), 0)` (`Margin %`) → `Line` (`Marker` checked, **`Smooth` UNCHECKED** so discrete buckets aren't connected by misleading curves) on `Secondary` Y.
  5. **Zero-Line Alignment (`Customize`):**
     - Set **Primary Y Bounds:** `Min = -400000`, `Max = 400000` (D3 format `$,.0f`).
     - Set **Secondary Y Bounds:** `Min = -1.2`, `Max = 1.2` (format `,.1%`).
     - Because both axes are symmetric (`1:1` ratio above/below zero), **`$0` and `0.0%` share the exact center horizontal gridline**!

---

### Chart 8: `Net Profit by Sub-Category (Winners vs. Loss Makers)` (`Bar Chart`, 6 cols)
- **Logical Reasoning:** Ranks all 17 product sub-categories from highest profit contributor (`Copiers +$56,094`) down to deepest loss leak (`Tables -$17,753`).
- **Steps to Build:**
  1. **Chart Type:** `Bar Chart` → `Customize`: **`Bar orientation = Horizontal`**.
  2. **Data:** `X-axis` = `Sub-Category`, `X-Axis Sort By` = `Net Profit` (`Ascending` checked so `Copiers` sits at top), `Metric` = `SUM("Profit")` (`Net Profit`).
  3. **Customize:** Check **`Show value`**, uncheck `Show legend`, set `Y Axis → Label Interval = All`, set `X Axis → Axis Format = $,.0f` (renders negative numbers cleanly as `-$17,753` rather than `"$ -17,753"`), and apply dynamic red/teal coloring + clean `$30K` ticks via **ECharts Options**:
     ```json
     {
       "xAxis": { "min": -30000, "max": 60000, "interval": 30000 },
       "yAxis": { "axisLabel": { "margin": 20 } },
       "visualMap": {
         "show": false,
         "dimension": 0,
         "pieces": [
           { "lte": 0, "color": "#DC2626" },
           { "gt": 0, "color": "#0D9488" }
         ]
       }
     }
     ```

---

## Tab 3: `3. Regional`

### Chart 9: `US State Profit Margin % (Red = Loss, Blue = Profit)` (`Country Map`, 6 cols)
- **Logical Reasoning:** Coloring states by *Revenue* merely mirrors state population (`CA`, `NY`, `TX`) and hides that **Texas (-15.1%)**, **Ohio (-21.7%)**, **Colorado (-20.3%)**, **Illinois (-15.7%)**, and **Pennsylvania (-13.4%)** are losing money. Coloring by **Profit Margin %** on a diverging `red/blue` scale exposes regional discount abuse immediately.
- **Steps to Build:**
  1. **Chart Type:** `Map → Country Map` | **`Country`**: `USA`.
  2. **`ISO 3166-2 Codes` (`Custom SQL`, labeled `State ISO`):** Map `"State/Province"` full names to `'US-AL'`..`'US-WY'` (full SQL in [`02_superset_virtual_dataset.sql`](../sql/02_superset_virtual_dataset.sql)).
  3. **`Metric`:** `SUM("Profit") / NULLIF(SUM("Sales"), 0)` (`Profit Margin %`).
  4. **`Filters`:** `Country/Region = 'United States'`.
  5. **`Chart Options`:** `Number format` = `,.1%` | `Linear Color Scheme` = **`red/blue`**.

---

### Chart 10: `Regional Manager Scorecard & Return Risk` (`Table`, 6 cols)
- **Logical Reasoning:** Ties regional metrics directly to leadership accountability across all 4 Regional Managers, surfacing **Central's discount-driven margin problem** alongside **West's return-rate anomaly**.
- **Steps to Build:**
  1. **Chart Type:** `Table` (`Aggregate` mode) | **Dimensions:** `Region`, `Regional Manager`.
  2. **Metrics:**
     - `Orders`: `COUNT(DISTINCT "Order ID")` (`,d`)
     - `Revenue`: `SUM("Sales")` (`$,.2f`)
     - `Net Profit`: `SUM("Profit")` (`$,.2f`)
     - `Margin %`: `SUM("Profit") / NULLIF(SUM("Sales"), 0)` (`,.1%`)
     - `Avg Disc`: `AVG("Discount")` (`,.1%`)
     - `Return Rate %`: `COUNT(DISTINCT CASE WHEN "Returned"='Yes' THEN "Order ID" END)*1.0 / NULLIF(COUNT(DISTINCT "Order ID"), 0)` (`,.1%`)
  3. **Sort & Totals:** Sort by `SUM("Sales")` descending, check **`Show summary`**.
  4. **Customize:** **Uncheck `Show cell bars`** (prevents high discounts from getting misleading green bars!), and add **Custom conditional formatting** (`background color`):
     - `Margin % < 0.1` → `error` (red — flags Central's `7.9%` margin)
     - `Avg Disc > 0.2` → `error` (red — flags Central's `24.1%` discount right beside its margin!)
     - `Return Rate % > 0.1` → `alert` (amber — flags West's `11.6%` return rate)

---

## Tab 4: `4. Action List`

### Chart 11: `Top 15 Loss-Making Products Watchlist` (`Table`, 12 cols + Markdown Callout)
- **Logical Reasoning:** Converts analytical insights into an operational action sheet for the pricing/deal-desk team, paired with a Markdown header explaining that these `-\$34.6K` losses come from `1–7` heavily discounted orders (`20%–55%` discount) per SKU.
- **Steps to Build:**
  1. **Chart Type:** `Table` (`Aggregate` mode) | **Dimensions:** `Product Name`, `Category`, `Sub-Category`.
  2. **Metrics:** `Orders` (`,d`), `Sales` (`$,.2f`), `Avg Disc` (`,.1%`), `Net Profit` (`$,.2f`), `Margin %` (`,.1%`).
  3. **Sorting & Limit:** `Sort query by` = `SUM("Profit")` (**`Sort descending` UNCHECKED** so worst losses appear first), **`Row limit`** = `15`.
  4. **Customize:** Check **`Search box`**, **uncheck `Show cell bars`**, and add **Custom conditional formatting**:
     - `Avg Disc >= 0.2` → `alert` (amber gradient — spotlights high-discount deals)
     - `Net Profit < 0` → `error` (red gradient — spotlights severity of dollar loss)
