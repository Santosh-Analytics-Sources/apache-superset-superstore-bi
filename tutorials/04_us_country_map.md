# Tutorial 04: US Choropleth Map (`Superstore US Sales by State`)

![Superstore US Sales by State](../assets/tutorials/tut_04_country_map.png)

## 1. Why & When to Choose `Country Map` (and Solving the Blank-Grey Map Issue)
Superset's **`Country Map`** (`country_map`) renders clean, zero-dependency state/province choropleth maps without requiring an external Mapbox API token.

> **Why Most Superstore Maps Render Completely Grey:**
> Superstore's `"State/Province"` column stores full state names (`'California'`, `'Texas'`, `'New York'`), whereas Superset's `Country Map` (`USA`) strictly matches **ISO 3166-2 subdivision codes** (`'US-CA'`, `'US-TX'`, `'US-NY'`). Using the **`Custom SQL`** tab right inside the `ISO 3166-2 Codes` field solves this cleanly without modifying the underlying database table!

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click the **`Map`** category on the left → click **`Country Map`** → click **`Create new chart`**.

### Step 2: Configure `Query` & `Chart Options`
1. **`Country`**: select **`USA`**.
2. **`ISO 3166-2 Codes`**:
   - Click **`+ Drop a column/metric here or click`** → switch to the **`Custom SQL`** tab.
   - Rename via the pencil icon to **`State ISO`**, paste the mapping below, and click **`Save`**:
     ```sql
     CASE "State/Province"
       WHEN 'Alabama' THEN 'US-AL'
       WHEN 'Alaska' THEN 'US-AK'
       WHEN 'Arizona' THEN 'US-AZ'
       WHEN 'Arkansas' THEN 'US-AR'
       WHEN 'California' THEN 'US-CA'
       WHEN 'Colorado' THEN 'US-CO'
       WHEN 'Connecticut' THEN 'US-CT'
       WHEN 'Delaware' THEN 'US-DE'
       WHEN 'District of Columbia' THEN 'US-DC'
       WHEN 'Florida' THEN 'US-FL'
       WHEN 'Georgia' THEN 'US-GA'
       WHEN 'Hawaii' THEN 'US-HI'
       WHEN 'Idaho' THEN 'US-ID'
       WHEN 'Illinois' THEN 'US-IL'
       WHEN 'Indiana' THEN 'US-IN'
       WHEN 'Iowa' THEN 'US-IA'
       WHEN 'Kansas' THEN 'US-KS'
       WHEN 'Kentucky' THEN 'US-KY'
       WHEN 'Louisiana' THEN 'US-LA'
       WHEN 'Maine' THEN 'US-ME'
       WHEN 'Maryland' THEN 'US-MD'
       WHEN 'Massachusetts' THEN 'US-MA'
       WHEN 'Michigan' THEN 'US-MI'
       WHEN 'Minnesota' THEN 'US-MN'
       WHEN 'Mississippi' THEN 'US-MS'
       WHEN 'Missouri' THEN 'US-MO'
       WHEN 'Montana' THEN 'US-MT'
       WHEN 'Nebraska' THEN 'US-NE'
       WHEN 'Nevada' THEN 'US-NV'
       WHEN 'New Hampshire' THEN 'US-NH'
       WHEN 'New Jersey' THEN 'US-NJ'
       WHEN 'New Mexico' THEN 'US-NM'
       WHEN 'New York' THEN 'US-NY'
       WHEN 'North Carolina' THEN 'US-NC'
       WHEN 'North Dakota' THEN 'US-ND'
       WHEN 'Ohio' THEN 'US-OH'
       WHEN 'Oklahoma' THEN 'US-OK'
       WHEN 'Oregon' THEN 'US-OR'
       WHEN 'Pennsylvania' THEN 'US-PA'
       WHEN 'Rhode Island' THEN 'US-RI'
       WHEN 'South Carolina' THEN 'US-SC'
       WHEN 'South Dakota' THEN 'US-SD'
       WHEN 'Tennessee' THEN 'US-TN'
       WHEN 'Texas' THEN 'US-TX'
       WHEN 'Utah' THEN 'US-UT'
       WHEN 'Vermont' THEN 'US-VT'
       WHEN 'Virginia' THEN 'US-VA'
       WHEN 'Washington' THEN 'US-WA'
       WHEN 'West Virginia' THEN 'US-WV'
       WHEN 'Wisconsin' THEN 'US-WI'
       WHEN 'Wyoming' THEN 'US-WY'
     END
     ```
3. **`Metric`**: `Simple` tab → `Sales` | `SUM` → rename to **`Total Sales`** → **`Save`**.
4. **`Filters`**: `Country/Region` `Equals (=)` `'United States'` *(excludes Canadian province rows)*.
5. **`Chart Options`**:
   - **`Number format`**: `$,.2f (12345.432 => $12,345.43)` *(shows exact state sales on hover, e.g., California `$457,687.63`)*.
   - **`Linear Color Scheme`**: **`dark blues`** *(note: for profitability analysis rather than top-line volume, swap the metric to `SUM("Profit") / NULLIF(SUM("Sales"), 0)` and choose the diverging `red/blue` palette as demonstrated in `/project`)*.
6. Click **`Create chart`** and save as **`Superstore US Sales by State`**.
