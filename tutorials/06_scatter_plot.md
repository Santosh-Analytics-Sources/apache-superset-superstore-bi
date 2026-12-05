# Tutorial 06: Sales vs. Profit Scatter Plot (`Superstore Sales vs. Profit Scatter Plot`)

![Superstore Sales vs. Profit Scatter Plot](../assets/tutorials/tut_06_scatter.png)

## 1. Why & When to Choose a `Scatter Plot`
Aggregated bar charts hide dispersion and outliers. Plotting **`Sales ($)`** on a continuous numeric X-axis against **`Total Profit ($)`** on the Y-axis across `6,500+` order points exposes Superstore's classic **fan-out profitability cone**: as deal size grows toward `$5,000`, undiscounted `Technology` and `Office Supplies` orders fan sharply upward (`+$3,000` to `+$5,000` profit), while heavily discounted `Machines`, `Binders`, and `Tables` fan sharply downward below the `$0` break-even line (`-$3,000` to `-$6,600` loss).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click the **`Evolution`** (or **`Correlation`**) category → click **`Scatter Plot`** (`echarts_timeseries_scatter`) → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`X-axis`**: select **`Sales`** *(leave `Force categorical` **unchecked** so Superset renders a true continuous numeric X-axis rather than thousands of text labels!)*.
2. **`Metrics`** (Y-axis): `Simple` tab → `Profit` | `SUM` → rename to **`Total Profit`** → **`Save`**.
3. **`Dimensions`** (Color Series): select **`Category`** (`Technology`, `Office Supplies`, `Furniture`) → **`Save`**.
4. **`Filters`** *(Critical Outlier Tip)*:
   - Add **`Sales <= 5000`** (`Simple` tab → `Sales` | `<=` | `5000` → **`Save`**).
   > **Why filter `Sales <= 5000`?** Superstore contains a few extreme `$10K–$22K` enterprise outliers that squash 99% of orders into a narrow vertical stripe on the left. Capping X at `$5,000` reveals the true distribution across `6,520` points.
5. **`Row limit`**: **`10000`** *(ensures negative-profit orders aren't truncated by a small default row limit)*.
6. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. **`Chart Title` / Axes**:
   - **`X Axis Title`**: `Sales ($)` | **`X Axis Title Margin`**: `30`.
   - **`Y Axis Title`**: `Total Profit ($)` | **`Y Axis Title Margin`**: `75` *(prevents collision with `$ -9,000`)* | **`Position`**: `Left`.
2. **`Chart Options`**:
   - **`Sort Series By`**: `Total value` | **`Color Scheme`**: **`Superset Colors`**.
   - Check **`Marker`** and set **`Marker Size`** = **`6`**.
3. **`Legend`**: Check **`Show legend`** | **`Orientation`**: `Top`.
4. **`X Axis`**:
   - **`X Axis Number Format`**: `,d (12345.432 => 12,345)`.
   - Uncheck **`Truncate X Axis`** and set **`X Axis Bounds`**: `Min = 0`, `Max = 5000`.
5. **`Y Axis` & `Tooltip`**:
   - **`Y Axis Format`**: `,d` | **`Currency format`**: `Prefix` + `$ (USD)`.
   - Check **`Rich tooltip`** and **`Show total`**.
6. Click **`Update chart`** and save as **`Superstore Sales vs. Profit Scatter Plot`**.
