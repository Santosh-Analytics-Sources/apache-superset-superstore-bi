# Tutorial 03: Matrix Heatmap (`Superstore Sales Heatmap`)

![Superstore Sales Heatmap](../assets/tutorials/tut_03_heatmap.png)

## 1. Why & When to Choose a `Heatmap`
While a Pivot Table emphasizes exact subtotal arithmetic, a **Heatmap** (`heatmap_v2`) uses sequential color luminance across a 2D matrix (`17 Sub-Categories × 4 Regions = 68 cells`) so viewers spot concentration hotspots (like **West Chairs `$107,135`** and **East Phones `$102,362`**) and cold spots (**South Fasteners `$503`**) in under two seconds. Sorting the Y-axis by metric turns a chaotic checkerboard into a smooth top-to-bottom intensity gradient.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`Heatmap`** → click **`Create new chart`**.

### Step 2: Configure the `Data` Tab
1. **`X-Axis`**: select **`Region`** → **`Save`**.
2. **`Y-Axis`**: select **`Sub-Category`** → **`Save`**.
3. **`Metric`**: `Simple` tab → `Sales` | `SUM` → rename to **`Total Sales`** → **`Save`**.
4. **`Sort X Axis`**: **`Axis ascending`** (`Central`, `East`, `South`, `West`).
5. **`Sort Y Axis`**: **`Metric ascending`** *(places highest-revenue sub-categories like `Chairs` and `Phones` at the top down to `Fasteners` at the bottom)*.
6. **`Normalize Across`**: keep **`heatmap`**.
7. Click **`Create chart`**.

### Step 3: Configure the `Customize` Tab
1. **Palette & Crisp Grid Borders**:
   - **`Legend Type`**: `Continuous`.
   - **`Linear Color Scheme`**: **`dark blues`** *(automatically renders white text on dark navy high-value cells and dark text on pale ice-blue cells)*.
   - **`Border color`**: `#FFFFFF` (white) | **`Border width`**: `2`.
2. **Prevent Skipped or Clipped Labels (Crucial Step!)**:
   - **`X-scale interval`**: `1` *(shows all 4 Regions)*.
   - **`Y-scale interval`**: `1` *(by default ECharts skips every 2nd label on dense axes — setting `1` forces all 17 Sub-Categories to render!)*.
   - **`Left Margin`**: `125` *(prevents longer labels like `Furnishings` and `Accessories` from clipping)*.
3. **In-Tile Currency Labels**:
   - **`Value Format`**: `,d` | **`Currency format`**: `Prefix` + `$ (USD)`.
   - Check **`Legend`**, check **`Show percentage`**, and check **`Show Values`** *(prints `$ 107,135` cleanly inside every tile)*.
4. Click **`Update chart`** and save as **`Superstore Sales Heatmap`**.
