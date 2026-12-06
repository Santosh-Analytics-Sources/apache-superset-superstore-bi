# Tutorial 22: Uncapped 3D Sales Skyscrapers & Multi-Layer Supply Chain Map (`deck.gl Polygon` + `deck.gl Multiple Layers`)

### Part A — `Superstore 3D Sales Towers Map (deck.gl Polygon)`
![Superstore 3D Sales Towers Map (deck.gl Polygon)](../assets/tutorials/tut_22_deckgl_polygon.png)

### Part B — `Superstore Combined 3D Arcs & Sales Skyscrapers (deck.gl Multiple Layers)`
![Superstore Combined 3D Arcs & Sales Skyscrapers (deck.gl Multiple Layers)](../assets/tutorials/tut_22b_deckgl_multi_layers.png)

## 1. Why `deck.gl Polygon` + `deck.gl Multiple Layers` Is the Ultimate 3D Geo Stack
When building continental-scale 3D sales maps across the US and Canada (`Zoom = 3.2`, where `1 pixel ≈ 13 km`), Superset's **`deck.gl Grid`** (`GridLayer`) and **`deck.gl 3D Hexagon`** (`HexagonLayer`) hard-cap maximum column extrusion at **`1,000` meters (`1 km`)**, making continental blocks appear flat.

**`deck.gl Polygon`** (`deck_polygon`) has **no `1,000 m` normalization cap** and exposes a **`Multiplier`** (`elevationScale`) control: passing a square GeoJSON coordinate ring (`state_square_json` from [`04_superstore_geo_virtual_dataset.sql`](../project/sql/04_superstore_geo_virtual_dataset.sql)) with **`Elevation = SUM(Sales)`** and **`Multiplier = 2.5`** launches *California*, *New York*, *Washington*, *Texas*, *Pennsylvania*, and *Florida* skyward in exact proportion to revenue. Pairing that saved polygon layer with **[Tutorial 20's `deck.gl Arc` layer](./20_deckgl_arc_map.md)** inside **`deck.gl Multiple Layers`** (`deck_multi`) lands every regional fulfillment arc directly onto its destination state's 3D sales skyscraper!

> **Important `deck.gl Polygon` Metric Label Rule:**
> Superset throws a `Duplicate column/metric labels` error if both **`Elevation`** and **`Metric`** (color buckets) use the identical label `SUM(Sales)`. Keep **`Elevation`** as `SUM(Sales)` (`Simple` tab) and define **`Metric`** on the **`Custom SQL`** tab as `SUM("Sales") * 1` renamed to **`Sales ($)`**.

---

## 2. Exact Click-by-Click Steps

### Part A: Build Uncapped 3D Sales Skyscrapers (`deck.gl Polygon`)
1. Confirm **`sales_schema.Superstore_Geo`** includes `state_square_json` (from [`04_superstore_geo_virtual_dataset.sql`](../project/sql/04_superstore_geo_virtual_dataset.sql)).
2. Go to **`+` → `Chart`** → select **`sales_schema.Superstore_Geo`** → click **`Category → Map`** → select **`deck.gl Polygon`** → click **`Create new chart`**.
3. On the **`Data`** tab under **`Query`**:
   - **`Polygon Column`**: select **`state_square_json`** → **`Save`**.
   - **`Polygon Encoding`**: keep **`JSON`**.
   - **`Elevation`**: click **`1000`** → select **`Based on a metric`** → **`+ Add metric`** → `Simple` tab → `Sales` | `SUM` → **`Save`**.
   - **`Metric`** *(bucketed color fill)*: click **`+ Drop a column/metric here or click`** → **`Custom SQL`** tab → enter `SUM("Sales") * 1`, rename via the pencil icon to **`Sales ($)`**, and click **`Save`**.
4. Under **`Map`** (on **`Data`**):
   - **`Map Style`**: **`Streets (OSM)`** · uncheck **`Auto Zoom`**.
   - **`Viewport`**: **`Longitude = -96`**, **`Latitude = 39.5`**, **`Zoom = 3.2`**, **`Bearing = 0`**, **`Pitch = 52`** → **`OK`**.
5. On the **`Customize`** tab (`Polygon Settings`):
   - Keep **`Color Scheme Type`** = **`Linear palette`** and **`Linear Color Scheme`** = **`Superset Sequential #1`**.
   - Confirm **`Filled`** and **`Extruded`** are checked *(leave **`Stroked`** unchecked)*.
   - **`Multiplier`**: enter **`2.5`**.
6. Click **`Create chart`** and save standalone as **`Superstore 3D Sales Towers Map (deck.gl Polygon)`**.

---

### Part B: Overlay 3D Delivery Arcs + 3D Skyscrapers (`deck.gl Multiple Layers`)
1. Go to **`+` → `Chart`** → select **`sales_schema.Superstore_Geo`** → click **`Category → Map`** → select **`deck.gl Multiple Layers`** → click **`Create new chart`**.
2. Under **`Map`**:
   - **`Map Style`**: **`Streets (OSM)`** · uncheck **`Auto Zoom`**.
   - **`Viewport`**: **`Longitude = -96`**, **`Latitude = 39.5`**, **`Zoom = 3.2`**, **`Bearing = 0`**, **`Pitch = 48`** → **`OK`**.
   - **`deck.gl layers (charts)`**: select both saved charts:
     1. **`Superstore 3D Regional Delivery Arcs (deck.gl Arc)`**
     2. **`Superstore 3D Sales Towers Map (deck.gl Polygon)`**
3. Keep **`Query → Filters`** as `Order Date (No filter)` *(any dashboard or Explore time filter placed here automatically filters all child `deck.gl` layers)*.
4. Click **`Create chart`** and save standalone as **`Superstore Combined 3D Arcs & Sales Skyscrapers (deck.gl Multiple Layers)`**.
