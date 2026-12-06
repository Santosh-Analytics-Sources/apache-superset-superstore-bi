# Tutorial 10: Statistical Distribution Box Plot (`Superstore Sales Box Plot by Category (Across States)`)

![Superstore Sales Box Plot by Category (Across States)](../assets/tutorials/tut_10_box_plot.png)

## 1. Why & When to Choose a `Box Plot`
A **Box Plot** (`box_plot`) summarizes medians, interquartile ranges (`Q1`–`Q3`), `1.5x IQR` Tukey whiskers, and extreme outlier points across categories. Instead of hiding geographic skew behind a single regional or category average, plotting `SUM(Sales)` by **`Category`** distributed across **`State/Province`** reveals that most states cluster below `$30k` per category while mega-markets like California, New York, and Texas stand out as distinct upper outliers up to `~$160k`.

> **Two Key Superset 6.1.0 Gotchas for Box Plots:**
> 1. **Remove the Pre-Filled `Order Date` in `Distribute across`:** Superset automatically populates **`Distribute across`** with your dataset's default time column (`Order Date`) and displays a `Time Grain` dropdown. Click **`×`** on `Order Date` first to clear it (which hides `Time Grain`), then select **`State/Province`**.
> 2. **`Dimensions` vs. `Distribute across`:** **`Dimensions`** defines the separate boxes along the X-axis (`Category`: *Furniture*, *Office Supplies*, *Technology*), while **`Distribute across`** defines the underlying observation grain aggregated into points inside each box (`State/Province`).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** (`http://localhost:8088/chart/add`).
2. **1 · Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2 · Choose chart type:** on **`Featured`**, click **`Box Plot`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. **`Distribute across`**: click **`×`** to remove the default `Order Date`, click **`+ Drop a column here or click`** → select **`State/Province`** → **`Save`**.
2. **`Dimensions`**: select **`Category`** → **`Save`**.
3. **`Metrics`**: switch to **`Simple`** tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.
4. **`Whisker/outlier options`**: keep default **`Tukey`** *(plots `1.5x IQR` whiskers and individual outlier dots)*.

### Step 3: Configure the `Customize` Tab (`Chart Title`)
1. Under **`X Axis`**, set **`X Axis Title`** = **`Category`** *(auto-updates **`X Axis Title Margin`** to **`30`**)*.
2. Under **`Y Axis`**, set **`Y Axis Title`** = **`Total Sales`**, **`Y Axis Title Margin`** = **`50`**, and **`Y Axis Title Position`** = **`Left`**.
3. Click **`Create chart`** and save standalone as **`Superstore Sales Box Plot by Category (Across States)`**.
