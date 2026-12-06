# Tutorial 17: Target Benchmark Bullet Chart (`Superstore Total Sales KPI Bullet Chart`)

![Superstore Total Sales KPI Bullet Chart](../assets/tutorials/tut_17_bullet.png)

## 1. Why & When to Choose a `Bullet Chart`
Designed by BI pioneer Stephen Few as a compact alternative to dashboard gauges, a **Bullet Chart** (`bullet`) plots a primary KPI bar (`SUM(Sales)` = **`$2.33M`**) against shaded qualitative performance bands (**`Poor` / `Satisfactory` / `Good`**), a vertical benchmark line (**`Baseline`** = `$2.0M`), and an inverted triangle goal marker (**`Sales Target`** = `$2.5M`).

> **Key Superset 6.1.0 UI Quirk for Bullet Charts:**
> Unlike most Superset visualizations, **`Bullet Chart` has only a `Data` tab** *(there is no `Customize` tab)*. All six threshold and target marker text inputs (`Ranges`, `Range labels`, `Markers`, `Marker labels`, `Marker lines`, `Marker line labels`) sit directly inside **`Chart Options`** at the bottom of the **`Data`** tab.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`**, type `Bullet` in **`Search all charts`**, click **`Bullet Chart`** → click **`Create new chart`**.

### Step 2: Select the KPI Metric (`Data` Tab → `Query`)
1. **`Metric`**: `Simple` tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.
2. Keep **`Filters`** = **`Order Date (No filter)`** *(all-time total revenue: `$2,326,534.35`)*.

### Step 3: Set Ranges, Target Triangle & Baseline (`Data` Tab → `Chart Options`)
Scroll down to **`Chart Options`** on the **`Data`** tab and enter:
1. **`Ranges`**: `1500000, 2200000, 3000000`
2. **`Range labels`**: `Poor, Satisfactory, Good`
3. **`Markers`** *(inverted triangle)*: `2500000`
4. **`Marker labels`**: `Sales Target`
5. **`Marker lines`** *(vertical reference line)*: `2000000`
6. **`Marker line labels`**: `Baseline`
7. Click **`Create chart`** and save standalone as **`Superstore Total Sales KPI Bullet Chart`**.
