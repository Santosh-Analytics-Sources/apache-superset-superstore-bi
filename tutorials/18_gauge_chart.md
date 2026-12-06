# Tutorial 18: Executive Speedometer Gauge Chart (`Superstore Total Profit Target Gauge Chart`)

![Superstore Total Profit Target Gauge Chart](../assets/tutorials/tut_18_gauge.png)

## 1. Why & When to Choose a `Gauge Chart`
An ECharts **Gauge Chart** (`gauge_chart`) communicates executive progress toward a bounded ceiling (`$0` to `$400k` net profit) with instant traffic-light zone recognition (**Red** `< $150k`, **Amber** `$150k–$275k`, **Green** `$275k–$400k`). At **`$292k`** (`$292,296.81`), Superstore's needle sits cleanly inside the green target zone.

> **Two Superset `INTERVALS` Rules That Trip Up First-Time Builders:**
> 1. **Final Bound Must Equal `Max`:** Under **`Customize → INTERVALS → Interval bounds`**, the final comma-separated threshold (`150000,275000,400000`) must exactly match **`Max`** (`400000`).
> 2. **`Interval colors` Uses 1-Indexed Palette Integers (Not Hex Codes):** Instead of `#ff0000`, enter 1-based color positions from your chosen **`Color Scheme`**. In **`Superset Colors`**, **`6,7,3`** maps directly to **Red (`6`) → Amber/Yellow (`7`) → Green (`3`)**.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. On **`Featured`**, click **`Gauge Chart`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. Leave **`Dimensions`** empty *(adding a dimension splits the canvas into multiple mini-gauges)*.
2. **`Metric`**: `Simple` tab → **column** = **`Profit`**, **aggregate** = **`SUM`** → **`Save`**.
3. Keep **`Filters`** = `Order Date (No filter)` and **`Row limit`** = **`10`**.

### Step 3: Configure Scale, Currency & Color Zones (`Customize` Tab)
1. Under **`GENERAL`**:
   - **`Min`**: **`0`** · **`Max`**: **`400000`**.
   - **`Color Scheme`**: **`Superset Colors`**.
   - **`Currency format`**: **`Prefix`** + **`$ (USD)`**.
   - Confirm **`Show pointer`** and **`Animation`** are checked.
2. Under **`AXIS`**, check **`Show axis line ticks`** and **`Show split lines`**.
3. Under **`PROGRESS`**, keep **`Show progress`** and **`Overlap`** checked, and check **`Round cap`**.
4. Under **`INTERVALS`**:
   - **`Interval bounds`**: `150000,275000,400000`
   - **`Interval colors`**: `6,7,3`
5. Click **`Create chart`** and save standalone as **`Superstore Total Profit Target Gauge Chart`**.
