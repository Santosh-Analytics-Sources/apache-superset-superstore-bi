# Tutorial 23: Multi-Level Icicle Partition Chart (`Superstore Sales Hierarchy Partition Chart`)

![Superstore Sales Hierarchy Partition Chart](../assets/tutorials/tut_23_partition.png)

## 1. Why & When to Choose a `Partition Chart`
A **Partition Chart** (`partition` — also known in data visualization as a horizontal **Icicle Tree**) decomposes a grand-total metric (`SUM(Sales): 2,326,534`) from left to right across **`3–4` nested categorical levels** (`Region → Category → Sub-Category`). Unlike a radial **Sunburst** (where outer ring angles distort human area comparison) or a **2D Treemap** (where deep hierarchies lose clear parent-child alignment), a horizontal **Partition Chart** gives every hierarchy tier a uniform column width with proportional vertical height — and supports **interactive click-to-zoom** into any parent rectangle!

> **Three Key Superset 6.1.0 `Partition Chart` Tips:**
> 1. **Single-Tab Control Panel (`Data` Only):** Like `Bullet Chart`, `Partition Chart` has **no separate `Customize` tab** — `Query`, `Time Series Options`, `Chart Options`, and `Advanced Analytics` all live vertically inside the **`Data`** tab.
> 2. **Prevent Premature `"Other"` Grouping (`Partition Limit` & `Partition Threshold`):** Superset defaults **`Partition Limit = 5`** and **`Partition Threshold = 0.05`** (`5%`), which collapses sub-categories beyond the top 5 into an `"Other"` block. Setting **`Partition Limit = 8`** and **`Partition Threshold = 0.02`** (`2%`) reveals the core revenue-driving sub-categories inside every category while still keeping tiny `<2%` tail slivers clean and legible.
> 3. **Preset-Only `Number format` Dropdown:** Unlike ECharts charts, `Partition Chart`'s `Number format` dropdown only accepts built-in presets (no custom `$,.0f` typing) — pick **`,d (12345.432 => 12,345)`** for clean comma-separated whole dollars (`West: 739,814`).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Navigate to **`+` → `Chart`** (`http://localhost:8088/chart/add`).
2. **1 · Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2 · Choose chart type:** click **`All charts`**, type `Partition` in **`Search all charts`**, click **`Partition Chart`** → click **`Create new chart`**.

### Step 2: Configure Hierarchy & Metric (`Data` Tab → `Query`)
1. **`Metrics`**: click **`+ Drop columns/metrics here or click`** → switch to **`Simple`** tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → click **`Save`**.
2. **`Dimensions`** *(add in exact left-to-right hierarchy order)*:
   - Level 1: select **`Region`** → **`Save`**.
   - Level 2: select **`Category`** → **`Save`**.
   - Level 3: select **`Sub-Category`** → **`Save`**.
3. Keep **`Filters`** = `Order Date (No filter)` and **`Row limit`** = **`10000`**.
4. Under **`Time Series Options`**, leave **`Options`** set to **`Not Time Series`**.

### Step 3: Tune Partition Thresholds & Formatting (`Data` Tab → `Chart Options`)
1. **`Color Scheme`**: keep **`Superset Colors`**.
2. **`Number format`**: select **`,d (12345.432 => 12,345)`**.
3. **`Partition Limit`**: clear `5` and enter **`8`**.
4. **`Partition Threshold`**: clear `0.05` and enter **`0.02`**.
5. Confirm **`Rich Tooltip`** is checked *(and leave **`Log Scale`** unchecked)*.
6. Click **`Create chart`** and save standalone as **`Superstore Sales Hierarchy Partition Chart`**.
