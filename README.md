# End-to-End Retail Profitability BI Project & Apache Superset Tutorial Cookbook

**Stack:** `Tableau Superstore Data` → `Python (pandas + SQLAlchemy)` → `PostgreSQL` → `Apache Superset`

This repository contains **two comprehensive, production-grade resources** built on the classic retail **Superstore** dataset (`10,194` line items | `5,111` orders | `$2.33M` revenue | `2023–2026`):

1. **[End-to-End Executive BI Portfolio Project (`/project`)](./project/docs/01_postgres_and_superset_setup.md):** Full data engineering & BI workflow — ingesting raw multi-sheet Tableau Superstore data into PostgreSQL with zero join fan-out, modeling a semantic Virtual Dataset in Superset SQL Lab, uncovering `$157K` in discount-driven profit leaks, and engineering a 4-tab, 11-chart **`Superstore Executive BI Dashboard`**.
2. **[Apache Superset Visualization Tutorial Library (`/tutorials`)](./tutorials/README.md):** Standalone, click-by-click build guides, D3 & `Intl` format recipes, customization deep dives, 3D `deck.gl` geospatial layers, and *"when & why to choose each chart"* reasoning for **23 essential Superset chart types** (`Table`, `Pivot Table`, `Heatmap`, `US Country Map`, `Sankey`, `Scatter Plot`, `Treemap`, `Funnel`, `Bubble`, `Box Plot`, `Gantt`, `Radar`, `Word Cloud`, `Calendar Heatmap`, `Histogram`, `Horizon`, `Bullet`, `Gauge`, `Handlebars`, `deck.gl Arc`, `deck.gl 3D Hexagon`, `deck.gl Polygon + Multiple Layers`, and `Partition Chart`).

---

## Part 1: Flagship Portfolio Project — `Superstore Executive BI Dashboard`

### Architecture & Workflow
```text
┌─────────────────────────┐     ┌────────────────────────────┐     ┌───────────────────────────┐     ┌──────────────────────────────────┐
│ Tableau Superstore.xlsx │ ──► │ Python ETL Loader          │ ──► │ PostgreSQL (sales_schema) │ ──► │ Apache Superset Semantic Layer   │
│ • Orders (10,194 rows)  │     │ • Deduplicates Returns PK  │     │ • "Orders"  (Fact, idx)   │     │ • Virtual Dataset: Superstore    │
│ • People (4 managers)   │     │ • Enforces types & FKs     │     │ • "People"  (Dim)         │     │ • 4-Tab Executive Dashboard      │
│ • Returns (296 orders)  │     │ • Validates 0 join fan-out │     │ • "Returns" (Dim)         │     │ • 5 Top-Bar Interactive Filters  │
└─────────────────────────┘     └────────────────────────────┘     └───────────────────────────┘     └──────────────────────────────────┘
```

### Dashboard Tour (4 Single-Screen Tabs)

#### Tab 1 — `1. Executive Overview`
Headline KPI scorecards (`Total Revenue`, `Net Profit`, `Profit Margin`, and `Total Orders` via `Overall value`) with **100% formula-driven, filter-reactive `YoY` subheaders** (`Time Grain = Year`, `Comparison Period Lag = 1`), custom vector brand emblem & semantic `3px` KPI top accent borders, paired with a `'23 Q1`–`'26 Q4` dual-axis trajectory and category-by-segment operating margins.

![Tab 1 — Executive Overview](./assets/dashboard/tab1_executive_overview.png)

#### Tab 2 — `2. Margin Diagnostics`
Exposes the **20% Discount Profitability Cliff** (symmetric zero-aligned dual axes showing every discount tier `>20%` destroying net margin) alongside all 17 product sub-categories ranked from **Copiers (`+$56,094`)** down to **Tables (`-$17,753`)**.

![Tab 2 — Margin Diagnostics](./assets/dashboard/tab2_margin_diagnostics.png)

#### Tab 3 — `3. Regional`
Pairs a diverging **`red/blue` US State Profit Margin % Choropleth** (exposing loss-making states like **Texas `-15.1%`**, **Ohio `-21.7%`**, and **Illinois `-15.7%`**) with a **Regional Manager Accountability Scorecard** flagging Central's **`24.1%` average discount** and West's **`11.6%` order return rate** (`63.9%` of all company returns).

![Tab 3 — Regional Performance](./assets/dashboard/tab3_regional.png)

#### Tab 4 — `4. Action List`
Operational SKU-level margin recovery watchlist highlighting that the top 15 loss-making products (`-$34.6K`, ~`12%` of total net profit) stem from **1–7 heavily discounted deals (`20%–55%` off)** in *Machines* and *Tables* rather than defective products.

![Tab 4 — Action Watchlist](./assets/dashboard/tab4_action_list.png)

---

### Key Business Insights Uncovered
- **The 20% Discount Cliff:** Undiscounted orders earn a **+29.56% margin** (`+$326.7K`), and `11–20%` discounts remain healthy (**+11.68%**). Above `20%`, margins collapse (`21–30%`: **-10.18%**, `31–50%`: **-24.73%**, `>50%`: **-102.83%**), generating **-$157,039** in losses.
- **Furniture Margin Drag:** `Furniture` brings in `$754.7K` (`32.4%` of revenue) but nets just **2.61% margin** (`$19.7K`) due to heavily discounted *Tables* (`-$17.8K`) and *Bookcases* (`-$3.6K`), whereas `Technology` (`17.45%`) and `Office Supplies` (`17.22%`) generate **93.3%** of net profit.
- **Regional Risk Split:** Central (`Roxanne Rodriguez`) has the lowest margin (**7.9%**) due to `24.1%` average discounting, while West (`Sadie Pawthorne`) leads margin (**15.0%**) but experiences a **3.8x higher return rate (`11.6%`)** than any other region.

### Project Documentation Index
| Document | What It Covers |
|---|---|
| **[01 — PostgreSQL & Superset Setup](./project/docs/01_postgres_and_superset_setup.md)** | Extracting Tableau Superstore sheets, preventing join fan-out, Python ETL, PostgreSQL connection, and Virtual Dataset SQL |
| **[02 — Business Analysis & KPIs](./project/docs/02_business_analysis_and_kpis.md)** | Full data audit, YoY trajectory, discount cliff math, regional manager breakdown, and product loss concentration |
| **[03 — Dashboard Chart Build Guide](./project/docs/03_dashboard_chart_build_guide.md)** | Exact clicks, Custom SQL formulas, D3 formats, ECharts JSON overrides, and BI reasoning for all 11 dashboard charts |
| **[04 — BI Design Review (v1 → v2)](./project/docs/04_design_review_and_ux_refinements.md)** | How we audited v1 and fixed dual-axis zero alignment, inverted discount cell bars, revenue-vs-margin map encoding, and tab UX |
| **[05 — Step-by-Step Dashboard Creation Guide](./project/docs/05_dashboard_assembly_and_filters_guide.md)** | Exact click-by-click dashboard assembly: 4-tab architecture, 12-column grid widths/heights, Markdown callout, 5 top-bar Native Filters, `JSON Metadata` semantic colors, and publishing |
| **[SQL Scripts (`project/sql/`)](./project/sql/)** | PostgreSQL DDL & indexes (`01`), `Superstore` Virtual Dataset (`02`), KPI validation suite (`03`), and `Superstore_Geo` 3D coordinates dataset (`04`) |
| **[Python ETL (`project/etl/`)](./project/etl/load_superstore_to_postgres.py)** | Automated `pandas` + `SQLAlchemy` loader with post-load row & KPI verification |

---

## Part 2: Apache Superset Visualization Tutorial Library (`/tutorials`)

Built for learners and YouTube viewers mastering Apache Superset, this standalone cookbook walks through **every click, formatting code, conditional color rule, Superset 6.1.0 gotcha, and analytical use case** for **23 visualizations** built on `sales_schema.Superstore` and [`sales_schema.Superstore_Geo`](./project/sql/04_superstore_geo_virtual_dataset.sql):

| # | Visualization | Tutorial Guide | Key Superset Techniques Covered |
|---:|---|---|---|
| **01** | **Styled Executive Table** | [01_styled_table.md](./tutorials/01_styled_table.md) | `Aggregate` mode, custom column labels, D3 formats (`$,.2f`, `,.1%`), cell bars, red/green `Custom conditional formatting` |
| **02** | **Hierarchical Pivot Table** | [02_pivot_table.md](./tutorials/02_pivot_table.md) | Collapsible `Category → Sub-Category` rows, subtotals, `success` green heatmap, and the `key a-z` subtotal-sorting gotcha |
| **03** | **Sales Heatmap** | [03_heatmap.md](./tutorials/03_heatmap.md) | `dark blues` contrast palette, `#FFFFFF` tile borders, `Y-scale interval = 1` (preventing skipped labels), in-tile USD values |
| **04** | **US Sales Choropleth Map** | [04_us_country_map.md](./tutorials/04_us_country_map.md) | Solving the *"Why is my US Country Map blank grey?"* problem via `Custom SQL` ISO 3166-2 state mapping |
| **05** | **Sankey Flow Diagram** | [05_sankey_chart.md](./tutorials/05_sankey_chart.md) | Designing true braided cross-flows (`Region → Category`) vs. 1-to-many trees, metric sorting, `Modern sunset` palette |
| **06** | **Sales vs. Profit Scatter Plot** | [06_scatter_plot.md](./tutorials/06_scatter_plot.md) | Continuous numeric X-axis (`Force categorical` off), outlier filtering (`Sales <= 5000`), break-even fan analysis |
| **07** | **2-Level Nested Treemap** | [07_treemap.md](./tutorials/07_treemap.md) | Multi-level `Category → Sub-Category` drill-down, `Show Upper Labels` group headers, `Adaptive` currency labels |
| **08** | **Proportional Sales Funnel** | [08_funnel_chart.md](./tutorials/08_funnel_chart.md) | Why to switch `% calculation` from `Calculate from first step` to `Percent of total`, balanced trapezoid label fit |
| **09** | **Multi-Metric Bubble Chart** | [09_bubble_chart.md](./tutorials/09_bubble_chart.md) | Encoding 4 KPIs (`Sales`, `Profit`, `Quantity` size, `Category` color) on ECharts `bubble_v2` + `Y axis title margin = 50` |
| **10** | **Statistical Box Plot** | [10_box_plot.md](./tutorials/10_box_plot.md) | Clearing default `Order Date` in `Distribute across`, `Category × State/Province` Tukey quartiles & outlier dots |
| **11** | **Timeline Gantt Chart** | [11_gantt_chart.md](./tutorials/11_gantt_chart.md) | Native ECharts `gantt_chart` start/end durations, chronological `Ordering`, multi-column hover tooltips, wide Y-axis margins |
| **12** | **5-Spoke KPI Radar Chart** | [12_radar_chart.md](./tutorials/12_radar_chart.md) | Scaling wildly different metric spokes (`$740K` sales vs. `24.1%` discount) via `Customize Metrics` `Max` bounds |
| **13** | **Proportional Word Cloud** | [13_word_cloud.md](./tutorials/13_word_cloud.md) | Horizontal `flat` rotation, non-clipping `16–55` font bounds, metric-sorted product sub-category typography |
| **14** | **Daily Calendar Heatmap** | [14_calendar_heatmap.md](./tutorials/14_calendar_heatmap.md) | Solving `cal_heatmap`'s mandatory `Time Range` bound error, exclusive end-date boundary math, rounded `12px` daily cells |
| **15** | **Grouped Frequency Histogram** | [15_histogram.md](./tutorials/15_histogram.md) | ECharts `histogram_v2` equal-width numeric binning (`Bins = 10`), multi-category splits, within-bin percentage tooltips |
| **16** | **Profit & Loss Horizon Chart** | [16_horizon_chart.md](./tutorials/16_horizon_chart.md) | Compressing 17 sub-category daily profit/loss tracks onto one screen with folded positive/negative intensity bands |
| **17** | **Target Benchmark Bullet Chart** | [17_bullet_chart.md](./tutorials/17_bullet_chart.md) | Stephen Few KPI bar (`$2.33M`) with `Poor / Satisfactory / Good` bands, `$2.0M` baseline line, and `$2.5M` triangle target |
| **18** | **Speedometer Gauge Chart** | [18_gauge_chart.md](./tutorials/18_gauge_chart.md) | USD prefix formatting, rounded progress arcs, and 1-indexed palette color zones (`Interval colors = 6,7,3`) |
| **19** | **Custom HTML KPI Cards (`Handlebars`)** | [19_handlebars_kpi_cards.md](./tutorials/19_handlebars_kpi_cards.md) | Navigating `HTML_SANITIZATION`, `Intl.NumberFormat` `'en-US'` helpers, bracket-escaped metrics, and 2x2 KPI scorecards |
| **20** | **3D Regional Delivery Arcs (`deck.gl Arc`)** | [20_deckgl_arc_map.md](./tutorials/20_deckgl_arc_map.md) | Building `Superstore_Geo` in SQL Lab, zero-key `Streets (OSM)` basemaps, and `45°` pitched 3D hub-to-state arcs |
| **21** | **Spatial Hexagon Map (`deck.gl 3D Hexagon`)** | [21_deckgl_3d_hexagon_map.md](./tutorials/21_deckgl_3d_hexagon_map.md) | Continental `50 km` spatial binning (`Grid Size = 50000`), `Red to yellow` revenue heat scaling across US & Canada |
| **22** | **3D Skyscrapers & Multi-Layer Map** | [22_deckgl_polygon_and_multi_layers.md](./tutorials/22_deckgl_polygon_and_multi_layers.md) | Bypassing `GridLayer`'s `1,000 m` elevation cap with uncapped `deck.gl Polygon` towers (`Multiplier = 2.5`) + `deck.gl Multiple Layers` |
| **23** | **Multi-Level Icicle Partition Chart** | [23_partition_chart.md](./tutorials/23_partition_chart.md) | 3-level `Region → Category → Sub-Category` icicle decomposition, tuning `Partition Limit = 8` & `Partition Threshold = 0.02`, click-to-zoom |

---

## Quick Start (Reproduce Locally)

```bash
# 1. Clone the repository & install dependencies
git clone https://github.com/Santosh-Analytics-Sources/apache-superset-superstore-bi.git
cd apache-superset-superstore-bi
pip install -r requirements.txt

# 2. Configure PostgreSQL credentials & place 'Sample - Superstore.xlsx' in ./data/
cp .env.example .env

# 3. Load Orders, People & Returns into PostgreSQL (sales_schema) with automated KPI verification
python project/etl/load_superstore_to_postgres.py
```

Then connect PostgreSQL (`Company DB`) in Apache Superset, save [`02_superset_virtual_dataset.sql`](./project/sql/02_superset_virtual_dataset.sql) as `sales_schema.Superstore`, and follow **[03_dashboard_chart_build_guide.md](./project/docs/03_dashboard_chart_build_guide.md)**, **[05_dashboard_assembly_and_filters_guide.md](./project/docs/05_dashboard_assembly_and_filters_guide.md)**, or any guide in **[`/tutorials`](./tutorials/README.md)**.
