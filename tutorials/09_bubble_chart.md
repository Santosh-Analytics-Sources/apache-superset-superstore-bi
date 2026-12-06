# Tutorial 09: Multi-Metric Bubble Chart (`Superstore Sub-Category Bubble Chart (Sales vs. Profit)`)

![Superstore Sub-Category Bubble Chart (Sales vs. Profit)](../assets/tutorials/tut_09_bubble.png)

## 1. Why & When to Choose a `Bubble Chart`
An ECharts **Bubble Chart** (`bubble_v2`) encodes **four simultaneous dimensions of business performance** onto a single 2D plane: **X-Axis** (`SUM(Sales)`), **Y-Axis** (`SUM(Profit)`), **Bubble Size** (`SUM(Quantity)`), and **Color Series** (`Category`) across individual **Entities** (`Sub-Category`). It immediately separates high-revenue/high-profit winners (*Copiers*, *Phones*, *Binders*) from high-sales/negative-profit margin traps (*Tables* sitting below `0` on the Y-axis).

> **Two Key Superset 6.1.0 Design Tips for Bubble Charts:**
> 1. **Use `Bubble Chart` (`bubble_v2`), Not `Bubble Chart (legacy)`:** Under `All charts`, Superset lists both `Bubble Chart` and `Bubble Chart (legacy)` (`DEPRECATED`). Always pick the ECharts-based **`Bubble Chart`** (`Featured` tab) for interactive legend filtering (`All` / `Inv`) and responsive tooltips.
> 2. **Prevent Y-Axis Title Overlap (`Y axis title margin = 50`):** Superset defaults `Y axis title margin` to `15`, which causes vertical titles like `Total Profit` to collide with formatted tick labels (`-20k` to `60k`). Increasing **`Y axis title margin`** to **`50`** cleanly separates the axis title.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Navigate to **`+` → `Chart`** (`http://localhost:8088/chart/add`).
2. **1 · Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2 · Choose chart type:** on the **`Featured`** tab, click **`Bubble Chart`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. **`Dimension`** *(colors bubbles by product line)*: select **`Category`** → **`Save`**.
2. **`Entity`** *(one bubble per sub-category — 17 bubbles total)*: select **`Sub-Category`** → **`Save`**.
3. **`X Axis`**: switch to **`Simple`** tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.
4. **`Y Axis`**: **`Simple`** tab → **column** = **`Profit`**, **aggregate** = **`SUM`** → **`Save`**.
5. **`Bubble Size`**: scroll below **Filters** (`Order Date (No filter)`) → **`Simple`** tab → **column** = **`Quantity`**, **aggregate** = **`SUM`** → **`Save`**.

### Step 3: Configure the `Customize` Tab
1. Under **`Legend`**, confirm **`Show legend`** is checked (`Orientation` = **`Top`**).
2. Under **`X Axis`**, set **`X Axis Title`** = **`Total Sales`**.
3. Under **`Y Axis`**, set **`Y Axis Title`** = **`Total Profit`** and **`Y axis title margin`** = **`50`**.
4. Click **`Create chart`** *(becomes **`Update chart`**)* and save standalone as **`Superstore Sub-Category Bubble Chart (Sales vs. Profit)`**.
