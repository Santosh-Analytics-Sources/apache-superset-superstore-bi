# Tutorial 07: 2-Level Nested Treemap (`Superstore Sales Treemap`)

![Superstore Sales Treemap](../assets/tutorials/tut_07_treemap.png)

## 1. Why & When to Choose a `Treemap`
Pie and donut charts become unreadable beyond 4–5 slices. A **Treemap** (`treemap_v2`) encodes part-to-whole revenue proportions using nested rectangle area across **two hierarchy levels simultaneously** (`3 Categories → 17 Sub-Categories`), allowing viewers to compare both parent category blocks (`Technology $840k`, `Furniture $755k`, `Office Supplies $732k`) and individual sub-categories (`Chairs $336k`, `Phones $332k`, `Storage $225k`) — with built-in click-to-zoom drill-down and breadcrumb navigation.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Navigate to **`Charts` → `+ Chart`** (`http://localhost:8088/chart/add`).
2. **1. Choose a dataset:** select **`sales_schema.Superstore`**.
3. **2. Choose chart type:** click **`Treemap`** (under `Part of a Whole`) → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`Dimensions`**:
   - Add **`Category`** first, then add **`Sub-Category`** *(order matters: parent level first, child level second)*.
2. **`Metric`**: `Simple` tab → `Sales` | `SUM` → rename via pencil icon to **`Total Sales`** → **`Save`**.
3. **`Row limit`**: `10000`.
4. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. **`Color Scheme`**: select **`ECharts v5.x Colors`** *(vibrant group contrast with crisp dark text legibility)*.
2. Check **`Show Labels`** and check **`Show Upper Labels`** *(essential setting: adds the clean parent header bar above each category block showing `Technology: $ 840k`, `Furniture: $ 755k`, `Office Supplies: $ 732k`)*.
3. **`Label Type`**: **`Category and Value`**.
4. **`Number format` & `Currency format`**:
   - **`Number format`**: **`Adaptive formatting`** *(formats `$ 332k` and `$ 27.7k` compactly so smaller sub-category tiles don't overflow)*.
   - **`Currency format`**: **`Prefix`** + **`$ (USD)`**.
5. Click **`Update chart`** and save standalone as **`Superstore Sales Treemap`** (`Add to dashboard` left empty).
