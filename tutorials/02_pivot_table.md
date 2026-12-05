# Tutorial 02: Hierarchical Pivot Table (`Superstore Regional Sales Pivot Table`)

![Superstore Regional Sales Pivot Table](../assets/tutorials/tut_02_pivot_table.png)

## 1. Why & When to Choose a `Pivot Table`
A **Pivot Table** (`pivot_table_v2`) excels when stakeholders want to cross-tabulate a multi-level product hierarchy (`Category → Sub-Category`) against a clean set of horizontal columns (`Region`) with **expand/collapse `[+]`/`[-]` controls**, **category subtotals**, **row/column grand totals**, and **heatmap conditional coloring**.

> **Design Reasoning — Why Use 1 Metric Instead of 2?**
> If you place both `Total Sales` and `Total Profit` into Superset's Pivot Table with row totals enabled, `Total (Sum)` adds Sales + Profit dollars together into a meaningless combined figure and forces 8+ columns to scroll horizontally. Keeping a single metric (`Total Sales`) ensures `Total (Sum)` is 100% accurate (`$2,326,534`) and fits all 4 Regions cleanly on one 16:9 screen.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`Pivot Table`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`Columns`**: click **`+ Drop columns here or click`** → select **`Region`** → **`Save`** *(creates `Central`, `East`, `South`, `West` columns)*.
2. **`Rows`**:
   - Add **`Category`**, then add **`Sub-Category`** *(stacking two dimensions on `Rows` automatically enables collapsible `[-]`/`[+]` category trees)*.
3. **`Metrics`**: `Simple` tab → `Sales` | `SUM` → rename via pencil icon to **`Total Sales`** → **`Save`**.
4. **`Apply metrics on`**: keep **`Columns`** | **`Aggregation function`**: **`Sum`**.
5. **Totals & Subtotals**:
   - Check **`Show rows total`** *(right-hand `Total (Sum)` column)*.
   - Check **`Show rows subtotal`** *(bold `Subtotal` row beneath `Furniture`, `Office Supplies`, and `Technology`)*.
   - Check **`Show columns total`** *(bottom `Total (Sum)` grand total row)*.
6. Click **`Update chart`**.

### Step 3: Configure the `Customize` Tab
1. **`Value format`**: type and select **`$,.0f`** *(formats whole dollars like `$107,135` without cents so all 5 numeric columns stay compact)*.
2. **Sorting Gotcha (`Sort rows by`)**:
   - Keep **`Sort rows by`** = **`key a-z`** and **`Sort columns by`** = **`key a-z`**.
   > **Important Superset Gotcha:** If you change `Sort rows by` to `value descending` while `Show rows subtotal` is checked, Superset pulls all `Subtotal` rows out of their parent categories to the very top of the table! Keeping `key a-z` preserves clean `Category → Sub-Categories → Subtotal` nesting.
3. **`Conditional formatting` (Green Executive Heatmap)**:
   - Click **`+ Add new color formatter`**.
   - **`Column`**: `Total Sales` | **`Color scheme`**: **`success`** *(Green heatmap gradient)* | **`Operator`**: `>` | **Value**: `0` → click **`Apply`**.
4. Save as **`Superstore Regional Sales Pivot Table`**.
