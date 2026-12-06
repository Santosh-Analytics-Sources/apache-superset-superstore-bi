# Tutorial 14: Daily Activity Calendar Heatmap (`Superstore 2026 Daily Sales Calendar Heatmap`)

![Superstore 2026 Daily Sales Calendar Heatmap](../assets/tutorials/tut_14_calendar_heatmap.png)

## 1. Why & When to Choose a `Calendar Heatmap`
A **Calendar Heatmap** (`cal_heatmap`) arranges daily metric intensity into GitHub-style monthly calendar grids (`Domain = month`, `Subdomain = day`), making weekday seasonality, Q4 holiday surges, and zero-order gaps immediately visible across a full year (`324` active order days in `2026`).

> **Two Critical Superset 6.1.0 Gotchas for Calendar Heatmaps:**
> 1. **Explicit `Time Range` Bounds Are Mandatory:** Leaving **Time Range** at `No filter` triggers an `HTTP 400: Please provide both time bounds (Since and Until)` error. You must set explicit **`Start (inclusive)`** and **`End (exclusive)`** bounds under **`Custom`**.
> 2. **Avoid Empty Boundary Year Spillover:** Because **`End (exclusive)`** is exclusive while `MAX(Order Date)` in `Superstore` is `2026-12-30`, setting `End (exclusive)` to **`2026-12-31 00:00:00`** captures the entire year cleanly (whereas `2027-01-01` renders a trailing empty `January 2027` block).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`**, type `Calendar` in **`Search all charts`**, click **`Calendar Heatmap`** → click **`Create new chart`**.

### Step 2: Configure Time Bounds & Granularity (`Data` Tab)
1. Under **`Time`**:
   - Keep **`Time Column`** = **`Order Date`**.
   - Click **`No filter`** under **`Time Range`** → set **`Range type`** = **`Custom`**.
   - Set **`Start (inclusive)`** = **`Specific Date/Time`** → `2026-01-01 00:00:00`.
   - Set **`End (exclusive)`** = **`Specific Date/Time`** → `2026-12-31 00:00:00` → click **`APPLY`**.
2. Under **`Query`**:
   - Keep **`Domain`** = **`month`** and **`Subdomain`** = **`day`**.
   - **`Metrics`**: `Simple` tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.

### Step 3: Configure Cell Styling (`Customize` Tab)
1. **`Linear Color Scheme`**: **`Superset Sequential #1`**.
2. **`Cell Size`**: **`12`** · **`Cell Padding`**: **`2`** · **`Cell Radius`**: **`2`** *(rounded calendar squares)*.
3. **`Time Format`**: select **`%Y-%m-%d | 2019-01-14`** *(formats hover dates cleanly)*.
4. Confirm **`Legend`** and **`Show Metric Names`** are checked *(leave **`Show Values`** unchecked)*.
5. Click **`Create chart`** and save standalone as **`Superstore 2026 Daily Sales Calendar Heatmap`**.
