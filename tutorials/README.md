# Apache Superset Visualization Tutorial Cookbook (`Superstore`)

This directory contains **8 standalone, step-by-step Apache Superset visualization tutorials** created alongside our flagship Executive BI Dashboard project. While the main `/project` folder focuses on building a cohesive 4-tab executive margin command center, these guides teach **every click, formatting string, color rule, Superset quirk, and analytical design decision** across Superset's richest chart types using `sales_schema.Superstore`.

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
