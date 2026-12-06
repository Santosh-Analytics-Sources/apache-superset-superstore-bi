# Tutorial 21: Spatial Binning Hexagon Map (`Superstore 3D Sales Towers Map (deck.gl 3D Hexagon)`)

![Superstore 3D Sales Towers Map (deck.gl 3D Hexagon)](../assets/tutorials/tut_21_deckgl_hexagon.png)

## 1. Why & When to Choose `deck.gl 3D Hexagon`
**`deck.gl 3D Hexagon`** (`deck_hex`) dynamically aggregates point coordinates into regular hexagonal spatial cells of radius **`Grid Size`** (in meters) and shades/extrudes each cell by an aggregated metric (`SUM(Sales)`). Across all **59 US states/DC and Canadian provinces** in `Superstore_Geo`, a `Red to yellow` heat palette immediately highlights high-revenue coastal and Sunbelt anchors (*California* in gold, *New York* in amber, *Texas* and *Washington* in orange) against smaller markets in crimson.

> **Two Superset 6.1.0 `deck.gl` Spatial Grid Tips:**
> 1. **Scale `Grid Size` from `20` m to `50000` m (`50 km`):** Superset defaults `Grid Size` to `20` meters (street-corner resolution), which renders sub-pixel invisible dots on a North America map (`Zoom = 3.2`). Increasing **`Grid Size`** to **`50000`** (`50 km`) produces crisp, non-overlapping hexagons across all 59 states and provinces.
> 2. **Built-In `1,000 m` Elevation Cap at Continental Zoom:** Both `deck.gl 3D Hexagon` (`HexagonLayer`) and `deck.gl Grid` (`GridLayer`) normalize elevation internally onto `[0, 1000]` meters (`1 km`), which looks tall at city zoom (`Zoom >= 10`) but flat at continental zoom (`Zoom = 3.2`). For uncapped, towering continental 3D skyscrapers, see **[Tutorial 22 (`deck.gl Polygon` & `deck.gl Multiple Layers`)](./22_deckgl_polygon_and_multi_layers.md)**!

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Ensure **`sales_schema.Superstore_Geo`** is saved in SQL Lab from [`04_superstore_geo_virtual_dataset.sql`](../project/sql/04_superstore_geo_virtual_dataset.sql).
2. Go to **`+` → `Chart`** → select **`sales_schema.Superstore_Geo`**.
3. Click **`Category → Map`** → select **`deck.gl 3D Hexagon`** → click **`Create new chart`**.

### Step 2: Configure Coordinates & Sales Weight (`Data` Tab → `Query`)
1. **`Longitude & Latitude`**: set **`Longitude`** = **`state_lon`** and **`Latitude`** = **`state_lat`** → **`OK`**.
2. **`Bubble Size`** *(metric weight aggregated per hexagon)*: `Simple` tab → **column** = **`Sales`**, **aggregate** = **`SUM`** → **`Save`**.
3. Keep **`Row limit`** = `10000` and **`Ignore null locations`** checked.

### Step 3: Configure Hexagon Radius, Palette & 3D Camera (`Map` Section)
1. **`Map Style`**: **`Streets (OSM)`**.
2. **`Color Scheme Type`**: **`Categorical palette`** · **`Color Scheme`**: **`Red to yellow`**.
3. Uncheck **`Auto Zoom`**, click **`Viewport`**, and enter: **`Longitude = -96`**, **`Latitude = 39.5`**, **`Zoom = 3.2`**, **`Bearing = 0`**, **`Pitch = 50`** → **`OK`**.
4. **`Grid Size`**: enter **`50000`**.
5. Confirm **`Extruded`** is checked and **`Dynamic Aggregation Function`** = **`sum`**.
6. Click **`Create chart`** and save standalone as **`Superstore 3D Sales Towers Map (deck.gl 3D Hexagon)`**.
