# Tutorial 12: Multi-KPI Pentagon Radar Chart (`Superstore Regional KPI Radar Chart`)

![Superstore Regional KPI Radar Chart](../assets/tutorials/tut_12_radar.png)

## 1. Why & When to Choose a `Radar Chart`
A **Radar Chart** (`radar`) compares a small set of series (`3–4` **`Dimensions`** polygons, such as `Region`) across **`4–6` radial KPI spokes (`Metrics`)** simultaneously. In `Superstore`, plotting `West`, `East`, `Central`, and `South` across five spokes immediately reveals why `Central` trails in profitability: `West` and `East` dominate `SUM(Sales)`, `SUM(Profit)`, `SUM(Quantity)`, and `COUNT(*)`, while `Central` spikes outward on **`AVG(Discount)` (`24.1%`)** and collapses inward on **`SUM(Profit)`**.

> **Critical Superset Scaling Gotcha (`Customize Metrics` Bounds):**
> By default, ECharts leaves every spoke's `Max` on `auto` and applies the **single largest metric scale** (`~740k` from `SUM(Sales)`) to all spokes — crushing smaller metrics like `COUNT(*)` (`3,253`) and `AVG(Discount)` (`0.241`) into a single dot at the center! Always set per-spoke **`Max`** bounds under **`Customize → RADAR → Customize Metrics`** slightly above each metric's highest series value.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. On **`Featured`**, click **`Radar Chart`** → click **`Create new chart`**.

### Step 2: Configure Polygons & 5 KPI Spokes (`Data` Tab)
1. **`Dimensions`** *(colored polygons)*: select **`Region`** → **`Save`**.
2. **`Metrics`** *(radial spokes — add all 5 in order)*:
   - **`SUM(Sales)`**: `Simple` tab → `Sales` | `SUM` → **`Save`**.
   - **`SUM(Profit)`**: `Simple` tab → `Profit` | `SUM` → **`Save`**.
   - **`SUM(Quantity)`**: `Simple` tab → `Quantity` | `SUM` → **`Save`**.
   - **`COUNT(*)`**: `Saved` tab → select **`COUNT(*)`** → **`Save`**.
   - **`AVG(Discount)`**: `Simple` tab → `Discount` | `AVG` → **`Save`**.
3. Keep **`Row limit`** = **`10`** and click **`Create chart`**.

### Step 3: Set Independent Spoke Scales (`Customize` Tab)
1. Under **`LABELS`**, uncheck **`Show Labels`** *(prevents 20 overlapping numbers across the web; exact values appear on hover)*.
2. Under **`RADAR → Customize Metrics`**, click each metric item and set its **`Max`** bound (leaving **`Min`** at `0`):
   - **`SUM(Sales)`**: `Max` = **`800000`** *(West max: `739,814`)*
   - **`SUM(Profit)`**: `Max` = **`120000`** *(West max: `110,799`)*
   - **`SUM(Quantity)`**: `Max` = **`15000`** *(West max: `12,466`)*
   - **`count`** (`COUNT(*)`): `Max` = **`3500`** *(West max: `3,253`)*
   - **`AVG(Discount)`**: `Max` = **`0.3`** *(Central max: `0.241`)*
3. Confirm **`LEGEND → Show legend`** is checked (`Top`), click **`Update chart`**, and save standalone as **`Superstore Regional KPI Radar Chart`**.
