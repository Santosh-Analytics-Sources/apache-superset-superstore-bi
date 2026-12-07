# Apache Superset Visualization Tutorial Cookbook (`Superstore`)

This directory contains **23 standalone, step-by-step Apache Superset visualization tutorials** created alongside our flagship Executive BI Dashboard project. While the main `/project` folder focuses on building a cohesive 4-tab executive margin command center, these guides teach **every click, formatting string, color rule, Superset 6.1.0 quirk, and analytical design decision** across Superset's richest chart types (including ECharts, NVD3, custom Handlebars HTML scorecards, and multi-layer 3D `deck.gl` geospatial maps) using `sales_schema.Superstore` and [`sales_schema.Superstore_Geo`](../project/sql/04_superstore_geo_virtual_dataset.sql).

---

## Tutorial Index

1. **[01 — Styled Executive Table (`Superstore Sales & Profit Table`)](./01_styled_table.md)**
   - *When to use:* Multi-metric sub-category lookups requiring exact figures, interactive search, in-cell bars, and red/green profit highlights.
2. **[02 — Hierarchical Pivot Table (`Superstore Regional Sales Pivot Table`)](./02_pivot_table.md)**
   - *When to use:* Cross-tabulating hierarchical rows (`Category → Sub-Category`) against regional columns with subtotals, grand totals, and heatmap shading.
3. **[03 — Matrix Heatmap (`Superstore Sales Heatmap`)](./03_heatmap.md)**
   - *When to use:* Spotting high-density concentration hotspots across 68 `Sub-Category × Region` intersections at a glance.
4. **[04 — US Choropleth Map (`Superstore US Sales by State`)](./04_us_country_map.md)**
   - *When to use:* Visualizing geographic distribution across all US states without an external Mapbox API token — including the `Custom SQL` ISO 3166-2 fix for full state names.
5. **[05 — Sankey Flow Chart (`Superstore Sales Flow: Region to Category`)](./05_sankey_chart.md)**
   - *When to use:* Tracing how revenue streams flow and braid from geographic origins (`Region`) into product lines (`Category`).
6. **[06 — Correlation Scatter Plot (`Superstore Sales vs. Profit Scatter Plot`)](./06_scatter_plot.md)**
   - *When to use:* Evaluating order-level dispersion and discovering how heavy discounting fans large orders below the `$0` break-even line.
7. **[07 — Nested Hierarchy Treemap (`Superstore Sales Treemap`)](./07_treemap.md)**
   - *When to use:* Comparing part-to-whole revenue proportions across nested product hierarchies (`Category → Sub-Category`) with interactive click-to-zoom drill-down.
8. **[08 — Proportional Sales Funnel (`Superstore Sales Funnel`)](./08_funnel_chart.md)**
   - *When to use:* Communicating ranked tier proportions with clear inline category, dollar, and share-of-total labels.
9. **[09 — Multi-Metric Bubble Chart (`Superstore Sub-Category Bubble Chart (Sales vs. Profit)`)](./09_bubble_chart.md)**
   - *When to use:* Plotting 4 simultaneous KPIs (`Sales` on X, `Profit` on Y, `Quantity` as bubble radius, and `Category` color) across all 17 sub-categories.
10. **[10 — Statistical Distribution Box Plot (`Superstore Sales Box Plot by Category (Across States)`)](./10_box_plot.md)**
    - *When to use:* Comparing medians, interquartile ranges (`Q1–Q3`), Tukey whiskers, and state-level revenue outliers across product categories.
11. **[11 — Timeline Schedule Gantt Chart (`Project Schedule Gantt Chart (By Phase)`)](./11_gantt_chart.md)**
    - *When to use:* Visualizing start-to-end phase schedules and order fulfillment timelines with horizontal duration bars and rich hover metadata.
12. **[12 — Multi-KPI Pentagon Radar Chart (`Superstore Regional KPI Radar Chart`)](./12_radar_chart.md)**
    - *When to use:* Overlaying regional performance polygons across 5 differently scaled KPI spokes using custom per-metric `Max` bounds.
13. **[13 — Proportional Sales Word Cloud (`Superstore Sub-Category Sales Word Cloud`)](./13_word_cloud.md)**
    - *When to use:* Highlighting top revenue-driving product sub-categories with horizontal (`flat`), non-clipping proportional typography.
14. **[14 — Daily Activity Calendar Heatmap (`Superstore 2026 Daily Sales Calendar Heatmap`)](./14_calendar_heatmap.md)**
    - *When to use:* Inspecting daily order seasonality and holiday peaks across 12 monthly GitHub-style calendar grids (`324` active days).
15. **[15 — Grouped Frequency Histogram (`Superstore Order Quantity Histogram by Category`)](./15_histogram.md)**
    - *When to use:* Analyzing line-item order quantity distributions and skew across equal-width numeric bins split by product category.
16. **[16 — Multi-Series Horizon Chart (`Superstore 2026 Profit & Loss Horizon Chart by Sub-Category`)](./16_horizon_chart.md)**
    - *When to use:* Compressing 17 parallel daily profit-and-loss time series onto a single screen with folded positive/negative color bands.
17. **[17 — Target Benchmark Bullet Chart (`Superstore Total Sales KPI Bullet Chart`)](./17_bullet_chart.md)**
    - *When to use:* Measuring `$2.33M` actual revenue against qualitative `Poor / Satisfactory / Good` bands, a `$2.0M` baseline line, and a `$2.5M` target marker.
18. **[18 — Executive Speedometer Gauge Chart (`Superstore Total Profit Target Gauge Chart`)](./18_gauge_chart.md)**
    - *When to use:* Tracking net profit (`$292K`) on a `$0–$400K` executive dial with 1-indexed red/amber/green interval zones (`6,7,3`).
19. **[19 — Custom HTML KPI Card Grid (`Superstore Regional Executive KPI Cards (Handlebars)`)](./19_handlebars_kpi_cards.md)**
    - *When to use:* Building custom multi-metric 2x2 executive scorecards with `Intl.NumberFormat` formatting and sanitizer-safe share bars.
20. **[20 — 3D Hub-to-State Delivery Arcs (`Superstore 3D Regional Delivery Arcs (deck.gl Arc)`)](./20_deckgl_arc_map.md)**
    - *When to use:* Visualizing 3D regional hub-to-state supply-chain trajectories across all 59 US states and Canadian provinces over OpenStreetMap.
21. **[21 — Spatial Binning Hexagon Map (`Superstore 3D Sales Towers Map (deck.gl 3D Hexagon)`)](./21_deckgl_3d_hexagon_map.md)**
    - *When to use:* Aggregating geographic coordinates into `50 km` hexagonal spatial bins shaded from crimson to gold by `SUM(Sales)`.
22. **[22 — Uncapped 3D Sales Skyscrapers & Multi-Layer Map (`deck.gl Polygon` + `deck.gl Multiple Layers`)](./22_deckgl_polygon_and_multi_layers.md)**
    - *When to use:* Overcoming `GridLayer`'s `1,000 m` continental elevation cap with uncapped 3D sales skyscrapers and compositing 3D arcs + towers onto one map.
23. **[23 — Multi-Level Icicle Partition Chart (`Superstore Sales Hierarchy Partition Chart`)](./23_partition_chart.md)**
    - *When to use:* Decomposing grand-total revenue (`$2.33M`) left-to-right across 3+ nested levels (`Region → Category → Sub-Category`) with interactive click-to-zoom.
