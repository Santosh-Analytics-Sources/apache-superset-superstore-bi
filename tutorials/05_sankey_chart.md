# Tutorial 05: Sankey Flow Chart (`Superstore Sales Flow: Region to Category`)

![Superstore Sales Flow (Region to Category)](../assets/tutorials/tut_05_sankey.png)

## 1. Why & When to Choose a `Sankey Chart`
A **Sankey Chart** (`sankey_v2`) visualizes how a conserved measure (like revenue, traffic, or order volume) flows from a set of origin nodes (`Source`) into destination nodes (`Target`), where ribbon thickness is directly proportional to flow magnitude.

> **Design Reasoning — True Cross-Flows vs. Trees:**
> Choosing two independent dimensions like **`Region` → `Category`** creates **12 braided cross-flows** showing how every geographic region splits across `Technology`, `Furniture`, and `Office Supplies`. By contrast, pairing a strict parent-child hierarchy like `Category → Sub-Category` only branches outward without crossing ribbons (where a `Treemap` is a better fit). Also verify that `Source` and `Target` share no identical string labels so you never trigger cyclic-graph errors.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click the **`Flow`** category on the left → click **`Sankey Chart`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`Source`**: select **`Region`** (`East`, `West`, `Central`, `South`) → **`Save`**.
2. **`Target`**: select **`Category`** (`Technology`, `Furniture`, `Office Supplies`) → **`Save`**.
3. **`Metric`**: `Simple` tab → `Sales` | `SUM` → rename via pencil icon to **`Total Sales`** → **`Save`**.
4. Check **`Sort by metric`** *(orders thickest source/target nodes neatly from top to bottom)*.
5. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. Under **`Chart Options`**, set **`Color Scheme`** to **`Modern sunset`** *(produces distinct royal blue, violet, magenta, and coral source bars with smooth semi-transparent braided ribbons)*.
2. Click **`Update chart`** and save as **`Superstore Sales Flow (Region to Category)`**.
