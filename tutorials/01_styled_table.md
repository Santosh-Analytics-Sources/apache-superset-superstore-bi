# Tutorial 01: Styled Executive Table (`Superstore Sales & Profit Table`)

![Superstore Sales & Profit Table](../assets/tutorials/tut_01_table.png)

## 1. Why & When to Choose a Styled `Table`
Charts show shape and trend, while **Tables** deliver exact precision across multiple heterogeneous units (currency, unit counts, and percentages) simultaneously. By combining **Aggregate mode**, **interactive search**, **in-cell bars**, and **diverging conditional formatting**, a plain SQL result turns into an executive scorecard that immediately spotlights loss-making sub-categories (`Tables -$17,753.21`, `Bookcases -$3,632.07`, `Supplies -$1,171.39`) alongside top profit generators (`Copiers +$56,093.94`).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. In the top-right navigation bar, click **`+` → `Chart`**.
2. **1. Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2. Choose chart type:** click **`Table`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`Query mode`**: select **`Aggregate`**.
2. **`Dimensions`**:
   - Click **`+ Drop columns here or click`** → select **`Category`** → **`Save`**.
   - Click **`+ Drop columns here or click`** again → select **`Sub-Category`** → **`Save`**.
3. **`Metrics`** *(switch to the **`Simple`** tab and click the **pencil `edit` icon** at the top of each popover to rename)*:
   - `Sales` | `SUM` → rename to **`Total Sales`** → **`Save`**.
   - `Profit` | `SUM` → rename to **`Total Profit`** → **`Save`**.
   - `Quantity` | `SUM` → rename to **`Units Sold`** → **`Save`**.
   - `Discount` | `AVG` → rename to **`Avg Discount`** → **`Save`**.
4. **`Sort query by`**: `Simple` tab → `Sales` | `SUM` → **`Save`**, and check **`Sort descending`**.
5. Check **`Show summary`** *(adds the bold grand-total row at the bottom)*.
6. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. **`Options`**: Check **`Search box`** *(adds live client-side filtering: `Search 17 records...`)*.
2. **`Customize columns`** *(click each column → open the **`Number formatting`** tab → set **`D3 format`**)*:
   - **`Total Sales`**: `$,.2f (12345.432 => $12,345.43)` *(leave `Currency format` blank so you don't add a space or duplicate `$`)*.
   - **`Total Profit`**: `$,.2f (12345.432 => $12,345.43)`.
   - **`Units Sold`**: `,d (12345.432 => 12,345)`.
   - **`Avg Discount`**: `,.1% (12345.432 => 1,234,543.2%)`.
3. **`Visual formatting`**:
   - Keep **`Show cell bars`** and **`Add colors to cell bars for +/-`** checked *(note: if displaying risk columns like Discount where higher = worse, uncheck `Show cell bars` so high discounts aren't given green positive bars!)*.
4. **`Custom conditional formatting`** *(How the Red & Green Backgrounds Work)*:
   - **Rule 1 — Red Highlight for Losses:**
     - Click **`+ Add new color formatter`**.
     - **`Column`**: `Total Profit` | **`Color scheme`**: **`error`** *(Red/Rose)* | **`Formatting column`**: `Total Profit` | **`Formatting object`**: `background color` | **`Use gradient`**: checked | **`Operator`**: `<` | **`Target value`**: `0` → **`Apply`**.
   - **Rule 2 — Green Gradient for Positive Profit:**
     - Click **`+ Add new color formatter`**.
     - **`Column`**: `Total Profit` | **`Color scheme`**: **`success`** *(Green)* | **`Formatting column`**: `Total Profit` | **`Formatting object`**: `background color` | **`Use gradient`**: checked | **`Operator`**: `>` | **`Target value`**: `0` → **`Apply`**.
5. Title the chart **`Superstore Sales & Profit Table`** and click **`Save`**.
