# Tutorial 11: Timeline Schedule Gantt Chart (`Project Schedule Gantt Chart (By Phase)`)

![Project Schedule Gantt Chart (By Phase)](../assets/tutorials/tut_11_gantt.png)

## 1. Why & When to Choose a `Gantt Chart`
Introduced as a native ECharts visualization in modern Apache Superset (`gantt_chart`), **Gantt Chart** plots horizontal duration bars between a **`Start Time`** and **`End Time`** across categorical tracks (**`Y-axis`**), color-coded by **`Dimension`** (such as project phase, fulfillment status, or shipping mode).

> **Dataset & Superset Design Tips for Gantt Charts:**
> 1. **Built on `examples.project_management` (Adaptable to `Superstore`):** This tutorial uses Superset's 18-row `public.project_management` schedule table (`Project Alpha`, `Project Beta`, `Project Gamma`) so multiple sequential phases render along each row. To build an order-fulfillment Gantt on `sales_schema.Superstore`, map **`Start Time` = `Order Date`**, **`End Time` = `Ship Date`**, **`Y-axis` = `Order ID`**, **`Dimension` = `Ship Mode`**, and set **`Row limit` = `25`**.
> 2. **Wide Y-Axis Text Margin (`Y Axis Title Margin = 100`):** Because Y-axis track labels are full strings (`Project Alpha`, `Project Gamma`) rather than compact numbers, set **`Y Axis Title Margin`** to **`100`** so the vertical axis title sits cleanly to the left of the labels.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** (`http://localhost:8088/chart/add`).
2. **1 · Choose a dataset:** select **`public.project_management`** (`examples`).
3. **2 · Choose chart type:** on **`Featured`**, click **`Gantt Chart`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. **`Start Time`**: select **`start_time`** → **`Save`**.
2. **`End Time`**: select **`end_time`** → **`Save`**.
3. **`Y-axis`**: select **`project`** → **`Save`**.
4. **`Dimension`**: select **`phase`** → **`Save`** *(leave the **`Subcategories`** checkbox below it unchecked)*.
5. **`Tooltip (columns)`** *(added one column at a time via the `My column` popover)*:
   - Click **`+ Drop columns here or click`** → select **`status`** → **`Save`**.
   - Click **`+ Drop columns here or click`** again → select **`priority`** → **`Save`**.
6. **`Ordering`**: click **`Select ...`**, type `start_time`, select **`start_time [asc]`**, and press **`Esc`**.

### Step 3: Configure the `Customize` Tab
1. Under **`Chart Title → X Axis`**, enter **`X Axis Title`** = **`Timeline`** *(auto-sets margin to `30`)*.
2. Under **`Chart Title → Y Axis`**, enter **`Y Axis Title`** = **`Project`** and set **`Y Axis Title Margin`** = **`100`**.
3. Confirm **`Chart Options → Legend → Show legend`** is checked (`Type` = `Scroll`, `Orientation` = `Top`).
4. Click **`Create chart`** and save standalone as **`Project Schedule Gantt Chart (By Phase)`**.
