# Tutorial 20: 3D Hub-to-State Delivery Arcs (`Superstore 3D Regional Delivery Arcs (deck.gl Arc)`)

![Superstore 3D Regional Delivery Arcs (deck.gl Arc)](../assets/tutorials/tut_20_deckgl_arc.png)

## 1. Why & When to Choose `deck.gl Arc`
**`deck.gl Arc`** (`deck_arc`) renders 3D great-circle flight and logistics trajectories connecting origin coordinates (**`Start Longitude & Latitude`**) to destination coordinates (**`End Longitude & Latitude`**) over a WebGL-tilted basemap. Mapping Superstore's 4 regional fulfillment hubs (*Los Angeles*, *Chicago*, *Atlanta*, *New York*) to all **59 US states/DC and Canadian provinces** instantly visualizes supply-chain reach across North America.

> **Two Crucial Superset `deck.gl` Requirements:**
> 1. **Physical/Virtual Dataset Coordinate Columns Required:** Superset's `SpatialControl` does not accept inline `Custom SQL` expressions — first save [`04_superstore_geo_virtual_dataset.sql`](../project/sql/04_superstore_geo_virtual_dataset.sql) in SQL Lab as Virtual Dataset **`sales_schema.Superstore_Geo`** (`hub_lon`, `hub_lat`, `state_lon`, `state_lat`).
> 2. **Choose `Streets (OSM)` for Zero-Key Basemap Tiles:** `Streets (OSM)` renders clean OpenStreetMap tiles out of the box with no API token required *(whereas `Dark (OSM)` displays a Carto API-key watermark and `Mapbox` styles require a `MAPBOX_API_KEY`)*.

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Virtual Dataset & Chart
1. In **`SQL → SQL Lab`**, run [`04_superstore_geo_virtual_dataset.sql`](../project/sql/04_superstore_geo_virtual_dataset.sql) against **`Company DB` / `sales_schema`** and click **`Save → Save dataset`** as **`Superstore_Geo`**.
2. Go to **`+` → `Chart`** → select **`sales_schema.Superstore_Geo`**.
3. Click **`Category → Map`** → select **`deck.gl Arc`** → click **`Create new chart`**.

### Step 2: Configure Origin & Destination Coordinates (`Data` Tab → `Query`)
*(Note: `deck.gl Arc` uses a single **`Data`** tab with sections `Query`, `Map`, `Arc`, and `Advanced`.)*
1. **`Start Longitude & Latitude`**: select **`Longitude & Latitude columns`** → **`hub_lon`** | **`hub_lat`** → **`OK`**.
2. **`End Longitude & Latitude`**: select **`state_lon`** | **`state_lat`** → **`OK`**.
3. **`Tooltip contents`**: add **`State/Province`** and **`Region`** *(one column at a time)*.

### Step 3: Set 3D Camera & Regional Arc Colors (`Map` & `Arc` Sections)
1. Under **`Map`**:
   - **`Map Style`**: **`Streets (OSM)`**.
   - Uncheck **`Auto Zoom`**, click **`Viewport`**, and set: **`Longitude = -96`**, **`Latitude = 39.5`**, **`Zoom = 3.1`**, **`Bearing = 0`**, **`Pitch = 45`** → **`OK`**.
2. Under **`Arc`**:
   - **`Color Scheme Type`**: **`Categorical palette`**.
   - **`Categorical Color`**: **`Region`** · **`Color Scheme`**: **`Superset Colors`**.
   - **`Stroke Width`**: **`3`** · **`Legend Position`**: **`Top right`**.
3. Click **`Create chart`** and save standalone as **`Superstore 3D Regional Delivery Arcs (deck.gl Arc)`**.
