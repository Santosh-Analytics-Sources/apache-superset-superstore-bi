# Tutorial 15: Grouped Frequency Histogram (`Superstore Order Quantity Histogram by Category`)

![Superstore Order Quantity Histogram by Category](../assets/tutorials/tut_15_histogram.png)

## 1. Why & When to Choose a `Histogram`
An ECharts **Histogram** (`histogram_v2`) bins a continuous or discrete numeric column (`Quantity`, `Discount`, `Sales`) into equal-width frequency intervals to reveal skew, modal peaks, and tail behavior across raw line items (`10,000` rows). Grouping by **`Category`** across **`10` bins** (`1` to `14` units per order line) shows a classic right-skewed retail purchasing curve peaking at `1–3` units per line across all three product categories, with interactive bin tooltips displaying both exact counts and within-bin category shares.

> **Choosing Numeric Columns for Histograms:**
> Bounded numeric fields like **`Quantity`** (`1–14`) or **`Discount`** (`0.0–0.8`) produce clean, balanced multi-bin histograms across all rows immediately. When binning heavily right-skewed dollar columns like **`Sales`** (max `$22,638`), add a **`Filters`** rule such as `Sales <= 1000` so `98%` of everyday orders aren't compressed into a single left-most bar.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`**, type `Histogram` in **`Search all charts`**, click **`Histogram`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. **`Column`** *(lists numeric columns only)*: select **`Quantity`** → **`Save`**.
2. **`Dimensions`** *(splits each bin into grouped category bars)*: select **`Category`** → **`Save`**.
3. Keep **`Filters`** = `Order Date (No filter)` and **`Row limit`** = **`10000`**.
4. **`Bins`**: click the dropdown (defaults to `5`) → select **`10`**.
5. Leave **`Normalize`** and **`Cumulative`** unchecked.

### Step 3: Configure the `Customize` Tab (`Chart Options`)
1. Keep **`Color Scheme`** = **`Superset Colors`** and confirm **`Show legend`** is checked *(leave **`Show value`** unchecked)*.
2. **`X Axis Title`**: enter **`Order Quantity`**.
3. **`Y Axis Title`**: enter **`Order Count`**.
4. Click **`Create chart`** and save standalone as **`Superstore Order Quantity Histogram by Category`**.
