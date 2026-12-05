# Tutorial 08: Proportional Sales Funnel (`Superstore Sales Funnel`)

![Superstore Sales Funnel](../assets/tutorials/tut_08_funnel.png)

## 1. Why & When to Choose a `Funnel Chart`
A **Funnel Chart** (`funnel`) communicates ranked tier volumes from largest to smallest using centered tapering trapezoids with inline **category + dollar + share** labels.

> **Two Key Superset Design Tips for Funnel Charts:**
> 1. **Dimension Sizing:** Avoid dimensions with tiny tail slices (`<6%`), such as `Ship Mode` (`Same Day` is `5.56%`), because the bottom tip becomes narrower than its text label. A balanced 4-tier dimension like **`Region`** (`31.8%`, `29.7%`, `21.6%`, `16.8%`) centers every label cleanly inside its trapezoid.
> 2. **`% calculation` Mode:** Superset defaults to `Calculate from first step` (making the top bar read `100%` and comparing lower bars as ratios of the first row). When comparing mutually exclusive segments/regions rather than sequential conversion drop-offs, always switch **`% calculation`** to **`Percent of total`** so the percentages accurately sum to `100%`!

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Navigate to **`Charts` → `+ Chart`** (`http://localhost:8088/chart/add`).
2. **1. Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2. Choose chart type:** click **`Funnel Chart`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`Dimensions`**: select **`Region`** → **`Save`**.
2. **`Metric`**: `Simple` tab → `Sales` | `SUM` → rename via pencil icon to **`Total Sales`** → **`Save`**.
3. Check **`Sort by metric`** *(ranks `West $739,814` → `East $691,828` → `Central $503,171` → `South $391,722`)*.
4. **`% calculation`**: select **`Percent of total`**.
5. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. **`Color Scheme`**: select **`ECharts v5.x Colors`**.
2. **`Legend`**:
   - Check **`Show legend`**, set **`Orientation`** = **`Top`**, **`Margin`** = **`35`** *(separates the legend cleanly from the top `West` bar)*, and **`Sort legend`** = **`Sort by data`**.
3. **`Labels`**:
   - **`Label Contents`** & **`Tooltip Contents`**: **`Category, Value and Percentage`**.
   - **`Number format`**: `,d (12345.432 => 12,345)`.
   - **`Currency format`**: **`Prefix`** + **`$ (USD)`**.
   - Check **`Show Labels`** and **`Show Tooltip Labels`**.
4. Click **`Update chart`** and save standalone as **`Superstore Sales Funnel`** (`Add to dashboard` left empty).
