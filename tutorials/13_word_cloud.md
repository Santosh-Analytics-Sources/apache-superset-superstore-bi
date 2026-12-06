# Tutorial 13: Proportional Sales Word Cloud (`Superstore Sub-Category Sales Word Cloud`)

![Superstore Sub-Category Sales Word Cloud](../assets/tutorials/tut_13_word_cloud.png)

## 1. Why & When to Choose a `Word Cloud`
A **Word Cloud** (`word_cloud`) scales categorical text labels proportionally to an aggregated metric (`SUM(Sales)`), providing a rapid visual summary of dominant product lines, search terms, or geographic markets (`15–50` distinct items).

> **Two Readability Tips in Superset 6.1.0:**
> 1. **Use `Word Rotation = flat`:** Superset defaults `Word Rotation` to `square` (mixing horizontal and `90°` vertical words). Switching to **`flat`** renders all 17 sub-categories horizontally so viewers can scan every label effortlessly.
> 2. **Narrow the Font Size Spread (`16` to `55`):** The default `10`–`70` range makes bottom-tier categories (*Fasteners* `$8.5K`) nearly illegible while risking edge clipping on top categories (*Chairs* `$335.8K`, *Phones* `$331.8K`). Setting **`Minimum Font Size = 16`** and **`Maximum Font Size = 55`** keeps all 17 words crisp and unclipped.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`** *(Word Cloud is not on `Featured`)*, type `Word` in **`Search all charts`**, click **`Word Cloud`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab (`Query`)
1. **`Dimension`**: select **`Sub-Category`** → **`Save`**.
2. **`Metric`**: `Simple` tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.
3. Check **`Sort by metric`** and keep **`Row limit`** at **`100`**.

### Step 3: Configure the `Customize` Tab (`Options`)
1. **`Minimum Font Size`**: enter **`16`**.
2. **`Maximum Font Size`**: enter **`55`**.
3. **`Word Rotation`**: select **`flat`**.
4. **`Color scheme`**: select **`Superset Colors`**.
5. Click **`Create chart`** and save standalone as **`Superstore Sub-Category Sales Word Cloud`**.
