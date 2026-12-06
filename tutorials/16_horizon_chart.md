# Tutorial 16: Multi-Series Horizon Chart (`Superstore 2026 Profit & Loss Horizon Chart by Sub-Category`)

![Superstore 2026 Profit & Loss Horizon Chart by Sub-Category](../assets/tutorials/tut_16_horizon.png)

## 1. Why & When to Choose a `Horizon Chart`
A **Horizon Chart** (`horizon`) compresses **`15–30` parallel time-series tracks** onto a single screen without spaghetti-line clutter by folding vertical peaks into layered color-intensity bands and splitting positive vs. negative values into contrasting hues. Across all **17 Superstore Sub-Categories** in `2026`, Superset renders **positive profit spikes in warm yellow/orange/red bands** (*Paper*, *Accessories*, *Phones*, *Envelopes*) and **negative loss spikes in cool blue bands** (*Tables*, *Bookcases*, *Supplies*, *Machines*) — exposing chronic loss-makers at a glance.

> **Two Superset 6.1.0 Horizon Chart Notes:**
> 1. **No `Time Grain` Dropdown on `Horizon Chart`:** Unlike standard ECharts time-series charts, `Horizon Chart` plots directly at your `Time Column` (`Order Date`) timestamp grain. Bounding **Time Range** to a single year (`2026`) keeps daily profit/loss bands crisp and readable.
> 2. **`Value Domain = series` vs. `overall`:** Keeping **`Value Domain = series`** normalizes each sub-category strip against its own amplitude so smaller categories (*Labels*, *Art*) show clear seasonal rhythm; switch to `overall` when you want every strip scaled to a single global dollar maximum.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`**, type `Horizon` in **`Search all charts`**, click **`Horizon Chart`** → click **`Create new chart`**.

### Step 2: Configure Time, Metric & Strips (`Data` Tab)
1. Under **`Time`**:
   - Keep **`Time Column`** = **`Order Date`**.
   - Click **`No filter`** under **`Time Range`** → **`Range type`** = **`Custom`** → **`Start (inclusive)`** = `2026-01-01 00:00:00` and **`End (exclusive)`** = `2026-12-31 00:00:00` (`Specific Date/Time`) → click **`APPLY`**.
2. Under **`Query`**:
   - **`Metrics`**: `Simple` tab → **column** = **`Profit`**, **aggregate** = **`SUM`** → **`Save`**.
   - **`Dimensions`**: select **`Sub-Category`** → **`Save`**.
   - Leave **`Series limit`** = `None`, **`Contribution`** unchecked, and **`Row limit`** = **`10000`**.

### Step 3: Set Strip Height & Scaling (`Customize` Tab)
1. **`Series Height`**: select **`40`** *(fits all 17 sub-category strips cleanly on one screen without vertical crowding)*.
2. **`Value Domain`**: keep **`series`**.
3. Click **`Create chart`** and save standalone as **`Superstore 2026 Profit & Loss Horizon Chart by Sub-Category`**.
