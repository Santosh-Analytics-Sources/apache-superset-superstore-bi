# 2. Business Analysis, Data Audit & Strategic Findings

Before building a single chart in Apache Superset, we profiled `sales_schema.Superstore` in SQL Lab (see [`03_eda_and_kpi_validation.sql`](../sql/03_eda_and_kpi_validation.sql)) to define executive business questions, validate join math, and uncover the root causes of margin erosion.

---

## 1. Dataset Scope & Schema Profile
- **Date Range:** `2023-01-03` through `2026-12-30` (4 full calendar years, 16 quarters, 48 months)
- **Granularity:** `10,194` order line items across `5,111` distinct orders, `804` customers, and `1,862` products
- **Geographic Footprint:** `59` states/provinces across `542` cities in the **United States** (`98.74%` of revenue) and **Canada** (`1.26%` of revenue, `20.11%` margin, `0%` returns)
- **Data Hygiene:** `0` NULLs in `Regional Manager`, `Postal Code`, `Sales`, `Profit`, or `Order Date`

---

## 2. Core Executive KPIs & Multi-Year Trajectory

| Year | Orders | Customers | Total Revenue | Net Profit | Profit Margin % | Return Rate % |
|---|---:|---:|---:|---:|---:|---:|
| **2023** | 995 | 605 | \$494,040.21 | \$51,684.30 | 10.46% | 5.33% |
| **2024** | 1,053 | 577 | \$472,993.03 *(-4.3%)* | \$62,020.97 *(+20.0%)* | 13.11% | 5.79% |
| **2025** | 1,340 | 653 | \$613,933.58 *(+29.8%)* | \$82,665.20 *(+33.3%)* | 13.46% | 5.75% |
| **2026** | 1,723 | 704 | \$745,567.53 *(+21.4%)* | \$95,926.35 *(+16.0%)* | 12.87% | 6.09% |
| **Total (4 Yrs)** | **5,111** | **804** | **\$2,326,534.35** | **\$292,296.81** | **12.56%** | **5.79%** |

- **Average Order Value (AOV):** `\$455.20` (`\$2,326,534.35 / 5,111` distinct orders)
- **Seasonality:** Q4 (`September`, `November`, `December`) generates **42.6%** of annual revenue, peaking in November (`\$352.7K` sales) and December (`\$44.2K` profit).

---

## 3. Four Strategic Insights Driving the Dashboard Design

### Insight 1: The 20% Discount Profitability Cliff *(Primary Margin Leak)*
Splitting all `10,194` line items by discount band reveals a sharp structural cliff at **20% discount**:

| Discount Tier | Line Items | Total Revenue | Net Profit | Operating Margin % |
|---|---:|---:|---:|---:|
| **1. 0% (No Discount)** | 4,909 | \$1,105,290.26 | **+\$326,718.59** | **+29.56%** |
| **2. 1–10%** | 94 | \$54,962.39 | **+\$9,099.97** | **+16.56%** |
| **3. 11–20%** | 3,709 | \$792,152.89 | **+\$92,498.94** | **+11.68%** |
| **4. 21–30%** | 227 | \$103,226.66 | **-\$10,513.45** | **-10.18%** |
| **5. 31–50%** | 464 | \$195,990.51 | **-\$48,477.05** | **-24.73%** |
| **6. >50%** | 791 | \$74,911.64 | **-\$77,030.19** | **-102.83%** |

- **Business Implication:** Profitable orders (`8,228` lines) earn **+\$449,335.74** at an `8.04%` average discount, while the `1,901` loss-making lines (`18.6%` of volume) average a **`48.09%` discount** and destroy **-\$157,038.93** in profit. Enforcing an executive approval gate above a **20% discount cap** directly protects over \$135K+ in eroded profit.

### Insight 2: Category & Sub-Category Margin Divergence
- **Technology** (`\$839.9K` sales, **17.45% margin**) and **Office Supplies** (`\$731.9K` sales, **17.22% margin**) generate **93.3%** of company profit, anchored by **Copiers** (`+\$56.1K`, `37.2%` margin), **Phones** (`+\$45.1K`), **Accessories** (`+\$41.9K`), and **Paper** (`+\$34.5K`, `43.4%` margin).
- **Furniture** generates `\$754.7K` in top-line revenue (`32.4%` of the business) yet nets just **\$19,730 (2.61% margin)** across all three customer segments (`1.9%–3.4%`), dragged negative by **Tables** (**-\$17,753**, `25.8%` avg discount) and **Bookcases** (**-\$3,632**).

### Insight 3: Regional Manager Asymmetry — Discount Abuse vs. Return Surge
| Region | Regional Manager | Orders | Revenue | Net Profit | Margin % | Avg Discount | Return Rate % |
|---|---|---:|---:|---:|---:|---:|---:|
| **West** | Sadie Pawthorne | 1,635 | \$739,813.61 | \$110,798.82 | 15.0% | 10.9% | **11.6%** *(189 of 296 returns)* |
| **East** | Chuck Magee | 1,475 | \$691,828.17 | \$94,883.26 | 13.7% | 14.3% | 3.0% |
| **Central** | Roxanne Rodriguez | 1,179 | \$503,170.67 | \$39,865.31 | **7.9%** | **24.1%** | 3.3% |
| **South** | Fred Suzuki | 822 | \$391,721.91 | \$46,749.43 | 11.9% | 14.7% | 2.9% |

- **Central** suffers severe margin compression (`7.9%`) due to `24.1%` average discounting concentrated in **Texas** (`-\$25.7K`, `37.0%` disc) and **Illinois** (`-\$12.6K`, `39.0%` disc).
- **West** delivers strong gross pricing discipline (`10.9%` avg discount, `15.0%` margin) but accounts for **63.9% of all returned orders** company-wide (`11.6%` return rate vs. `~3.0%` in all other regions), warranting fulfillment/QA investigation.

### Insight 4: Deal-Level Concentration in the Product Watchlist
The bottom 15 loss-making products account for **-\$34.6K** in losses (~12% of total net profit), led by *Cubify CubeX 3D Printer Double Head Print* (`-\$8,880` across 3 orders at `53.3%` discount) and *Lexmark MX611dhe* (`-\$4,590` across 4 orders at `40.0%` discount). Because each SKU has only **1–7 orders** at **20%–55% discounts**, these losses reflect isolated deal-desk discounting in *Machines* and *Tables* rather than defective products.
