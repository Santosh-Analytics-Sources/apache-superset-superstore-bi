# 5. Exact Step-by-Step Dashboard Creation, 4-Tab Grid Layout & Native Filters Guide (`Superstore Executive BI Dashboard`)

Once you have connected PostgreSQL (`Company DB`), created the `sales_schema.Superstore` Virtual Dataset ([`01_postgres_and_superset_setup.md`](./01_postgres_and_superset_setup.md)), and saved all **11 standalone charts** ([`03_dashboard_chart_build_guide.md`](./03_dashboard_chart_build_guide.md)), follow this exact click-by-click guide in **Apache Superset 6.1.0** to assemble, wire up, style, and publish **`Superstore Executive BI Dashboard`**.

---

## Step 1: Create the Blank Dashboard Shell

1. In the top navigation bar of Apache Superset, click **`Dashboards`** → click **`+ Dashboard`** in the top-right corner *(or click **`+` → `Dashboard`** from anywhere in Superset)*.
2. Click into the **`[ untitled dashboard ]`** title field at the top-left and type:
   ```text
   Superstore Executive BI Dashboard
   ```
3. Click **`Save`** in the top-right corner to create the initial draft, then click **`Edit dashboard`** to enter the drag-and-drop builder.

---

## Step 2: Build the 4-Tab Single-Screen Architecture

Instead of forcing executives to scroll down a 3-page vertical wall of charts, we organize the 12-column Superset grid into **4 focused, single-screen Tabs**:

1. In **`Edit dashboard`** mode, look at the right-hand builder sidebar and switch from the **`Charts`** tab to the **`Layout elements`** tab *(lists `Tabs`, `Row`, `Column`, `Header`, `Text / Markdown`, and `Divider`)*.
2. Drag **`Tabs`** from **`Layout elements`** onto the empty dashboard canvas.
3. Rename the default tab and add 3 more tabs using the **`+`** button next to the tab strip so you have **4 tabs** with these exact titles:
   - Tab 1: **`1. Executive Overview`**
   - Tab 2: **`2. Margin Diagnostics`**
   - Tab 3: **`3. Regional`**
   - Tab 4: **`4. Action List`**

---

## Step 3: Drag & Size Charts Inside Each Tab (12-Column Grid Blueprint)

Switch the right-hand builder sidebar back to the **`Charts`** tab. Use **`Filter your charts`** to search for each saved chart below, drag it into the target tab row, and drag its bottom-right resize handle to match the exact **Width (`1`–`12` columns)** and **Height (grid units)** used in our production layout:

### Tab 1 — `1. Executive Overview`

![Tab 1 — Executive Overview](../../assets/dashboard/tab1_executive_overview.png)

1. **Row 1 — Headline KPI Strip (`4 × 3 columns = 12 columns`, Height = `23`):**
   - Drag **`Total Revenue`** into Row 1 → resize to **Width `3`**, **Height `23`**.
   - Drag **`Net Profit`** to the right of `Total Revenue` inside the same Row 1 → resize to **Width `3`**, **Height `23`**.
   - Drag **`Profit Margin`** to the right of `Net Profit` in Row 1 → resize to **Width `3`**, **Height `23`**.
   - Drag **`Total Orders`** to the right of `Profit Margin` in Row 1 → resize to **Width `3`**, **Height `23`**.
2. **Row 2 — Trajectory & Segment Operating Margins (`8 + 4 = 12 columns`, Height = `38`):**
   - Drag **`Quarterly Revenue & Profit Margin Trajectory`** below Row 1 to start Row 2 → resize to **Width `8`**, **Height `38`**.
   - Drag **`Profit Margin % by Category & Segment`** into Row 2 to the right of the trajectory chart → resize to **Width `4`**, **Height `38`**.

| Row | Position | Saved Chart Title | Viz Type | Grid Width | Grid Height |
|---:|---|---|---|---:|---:|
| **1** | Cols `1–3` | `Total Revenue` | `Big Number with Trendline` | `3` | `23` |
| **1** | Cols `4–6` | `Net Profit` | `Big Number with Trendline` | `3` | `23` |
| **1** | Cols `7–9` | `Profit Margin` | `Big Number with Trendline` | `3` | `23` |
| **1** | Cols `10–12` | `Total Orders` | `Big Number with Trendline` | `3` | `23` |
| **2** | Cols `1–8` | `Quarterly Revenue & Profit Margin Trajectory` | `Mixed Chart` | `8` | `38` |
| **2** | Cols `9–12` | `Profit Margin % by Category & Segment` | `Bar Chart` | `4` | `38` |

---

### Tab 2 — `2. Margin Diagnostics`

![Tab 2 — Margin Diagnostics](../../assets/dashboard/tab2_margin_diagnostics.png)

1. Click the **`2. Margin Diagnostics`** tab on the canvas.
2. **Row 1 — Side-by-Side Root-Cause Diagnostics (`6 + 6 = 12 columns`, Height = `56`):**
   - Drag **`Discount Cliff: Profit & Margin by Discount Tier`** into Tab 2 → resize to **Width `6`**, **Height `56`**.
   - Drag **`Net Profit by Sub-Category (Winners vs. Loss Makers)`** to its right inside the same row → resize to **Width `6`**, **Height `56`**.

| Row | Position | Saved Chart Title | Viz Type | Grid Width | Grid Height |
|---:|---|---|---|---:|---:|
| **1** | Cols `1–6` | `Discount Cliff: Profit & Margin by Discount Tier` | `Mixed Chart` | `6` | `56` |
| **1** | Cols `7–12` | `Net Profit by Sub-Category (Winners vs. Loss Makers)` | `Bar Chart` (Horizontal) | `6` | `56` |

---

### Tab 3 — `3. Regional`

![Tab 3 — Regional Performance](../../assets/dashboard/tab3_regional.png)

1. Click the **`3. Regional`** tab on the canvas.
2. **Row 1 — Geographic Margin Map & Manager Accountability (`6 + 6 = 12 columns`, Height = `50`):**
   - Drag **`US State Profit Margin % (Red = Loss, Blue = Profit)`** into Tab 3 → resize to **Width `6`**, **Height `50`**.
   - Drag **`Regional Manager Scorecard & Return Risk`** to its right inside the same row → resize to **Width `6`**, **Height `50`**.

| Row | Position | Saved Chart Title | Viz Type | Grid Width | Grid Height |
|---:|---|---|---|---:|---:|
| **1** | Cols `1–6` | `US State Profit Margin % (Red = Loss, Blue = Profit)` | `Country Map` | `6` | `50` |
| **1** | Cols `7–12` | `Regional Manager Scorecard & Return Risk` | `Table` | `6` | `50` |

---

### Tab 4 — `4. Action List`

![Tab 4 — Action Watchlist](../../assets/dashboard/tab4_action_list.png)

1. Click the **`4. Action List`** tab on the canvas.
2. **Row 1 — Executive Context Banner (`12 columns`, Height = `12`):**
   - Switch the right-hand sidebar to **`Layout elements`** and drag **`Text / Markdown`** into Row 1 of Tab 4.
   - Resize it to **Width `12`**, **Height `12`**.
   - Click inside the Markdown card to edit it and paste this exact executive callout:
     ```markdown
     **Pricing Leak Note:** Top 15 losses total **-$34.6K** (~12% of net profit) across **1–7 orders each** at **20%–55% discounts** (mostly *Machines* & *Tables*) — deal-level discounting, not broken products.
     ```
3. **Row 2 — Operational SKU Recovery Watchlist (`12 columns`, Height = `67`):**
   - Switch back to **`Charts`** and drag **`Top 15 Loss-Making Products Watchlist`** directly below the Markdown banner → resize to **Width `12`**, **Height `67`**.

| Row | Position | Component / Chart Title | Type | Grid Width | Grid Height |
|---:|---|---|---|---:|---:|
| **1** | Cols `1–12` | Executive Pricing Leak Callout | `Text / Markdown` | `12` | `12` |
| **2** | Cols `1–12` | `Top 15 Loss-Making Products Watchlist` | `Table` | `12` | `67` |

4. Click **`Save`** in the top-right bar to save your 4-tab layout before configuring filters and dashboard metadata.

---

## Step 4: Configure the Top Filter Bar & Cross-Filtering

By default, Superset places filters in a collapsible left sidebar that executives often overlook. Moving the filter bar to **`Horizontal (Top)`** keeps all 5 global slicers visible across every tab without sacrificing horizontal chart width.

### 4A. Move Filter Bar to `Horizontal (Top)` & Enable Cross-Filtering
1. On the dashboard view, click the **gear icon (`setting`)** on the filter bar.
2. Hover **`Orientation of filter bar`** → click **`Horizontal (Top)`**.
3. In the same gear menu, confirm **`Enable cross-filtering`** is **checked** *(allows clicking any Region, Category, Segment, or Sub-Category bar/row on a chart to cross-filter the other 10 charts across all 4 tabs)*.

### 4B. Add the 5 Interactive Global Filters
1. Click the filter bar gear icon → click **`Add or edit filters and controls`** *(opens the **`Add or edit display controls`** modal)*.
2. Add the **5 filters** below in exact order using the **`+ New`** button in the left pane:

#### Filter 1: `Date Range` (`Time range`)
- **`Settings` tab:**
  - **`Filter Type`**: select **`Time range`**.
  - **`Filter name`**: enter **`Date Range`**.
  - Leave **`Filter has default value`** and **`Filter value is required`** unchecked *(defaults cleanly to `No filter` across `2023–2026` while allowing instant custom date slicing)*.
- **`Scoping` tab:** keep **`All panels`** checked *(applies to all 4 tabs and all 11 charts)*.

#### Filters 2–5: `Region`, `Segment`, `Category`, and `Returned` (`Value` Filters)
Create four **`Value`** filters on dataset **`Superstore`** (`sales_schema.Superstore`) with identical behavior:

| Order | `Filter name` | `Filter Type` | `Dataset` | `Column` | `Filter Configuration` | `Filter Settings` Checkboxes | `Scoping` |
|---:|---|---|---|---|---|---|---|
| **2** | **`Region`** | `Value` | `Superstore` | `Region` | Check **`Sort filter values`** → **`Sort ascending`** | Check **`Can select multiple values`** & **`Allow creation of new values`** | `All panels` |
| **3** | **`Segment`** | `Value` | `Superstore` | `Segment` | Check **`Sort filter values`** → **`Sort ascending`** | Check **`Can select multiple values`** & **`Allow creation of new values`** | `All panels` |
| **4** | **`Category`** | `Value` | `Superstore` | `Category` | Check **`Sort filter values`** → **`Sort ascending`** | Check **`Can select multiple values`** & **`Allow creation of new values`** | `All panels` |
| **5** | **`Returned`** | `Value` | `Superstore` | `Returned` | Check **`Sort filter values`** → **`Sort ascending`** | Check **`Can select multiple values`** & **`Allow creation of new values`** | `All panels` |

3. Click **`Save`** in the bottom-right corner of the **`Add or edit display controls`** modal.

---

## Step 5: Lock Semantic Metric Colors via `Dashboard Properties → JSON Metadata`

Without explicit `label_colors`, Superset assigns palette colors by series order — causing `Total Revenue` to appear blue on one chart and `Net Profit` to appear the same blue on another. Locking `label_colors` in **`JSON Metadata`** enforces a single semantic color system across the entire dashboard:

1. Click **`Edit dashboard`** in the top-right bar.
2. Click the **`...`** (*Menu actions trigger*) button in the top-right corner → click **`Edit properties`** *(opens the **`Dashboard properties`** modal)*.
3. Expand **`Styling`** and ensure **`Show chart query timestamps`** is **unchecked** for a clean executive look.
4. Expand **`Advanced settings`** at the bottom of the modal and locate the **`JSON Metadata`** editor.
5. Set (or merge) the **`label_colors`**, **`map_label_colors`**, **`filter_bar_orientation`**, and **`cross_filters_enabled`** keys inside **`JSON Metadata`**:

```json
{
  "color_scheme": "",
  "cross_filters_enabled": true,
  "filter_bar_orientation": "HORIZONTAL",
  "refresh_frequency": 0,
  "show_chart_timestamps": false,
  "shared_label_colors": [
    "Net Profit"
  ],
  "label_colors": {
    "Total Revenue": "#1F4E79",
    "Net Profit": "#0D9488",
    "Profit Margin %": "#D97706",
    "Margin %": "#D97706"
  },
  "map_label_colors": {
    "Consumer": "#1FA8C9",
    "Corporate": "#454E7C",
    "Home Office": "#5AC189"
  }
}
```

6. Click **`Apply`** in the bottom-right corner of the **`Dashboard properties`** modal.

---

## Step 6: Save, Publish & Final Executive Verification

1. In the top-right bar of **`Edit dashboard`** mode, click **`Save`**.
2. Next to the dashboard title (`Superstore Executive BI Dashboard`), click the **`Draft`** badge so it switches to **`Published`** *(makes the dashboard visible to non-owner viewers in the `Dashboards` list)*.
3. Run a quick 4-point post-build QA check:
   - **Top Filter Bar:** Select `Region = Central` in the top bar and confirm all 4 tabs dynamically update (`Profit Margin` shifts to **`7.92%`**). Click **`Clear all`** to reset.
   - **Tab 1 (`1. Executive Overview`):** Confirm all 4 KPI cards align cleanly on a single row (`$2,326,534`, `$292,297`, `12.56%`, `5,111`) above the `8 + 4` bottom row with zero vertical scrollbars inside cards.
   - **Tab 2 (`2. Margin Diagnostics`):** Verify `$0` on the left axis and `0.0%` on the right axis of **`Discount Cliff`** share the exact center horizontal gridline.
   - **Tab 3 & Tab 4 (`3. Regional` & `4. Action List`):** Click **`Texas`** or **`Central`** to verify cross-filtering highlights Texas's loss-making SKUs inside Tab 4's watchlist.
