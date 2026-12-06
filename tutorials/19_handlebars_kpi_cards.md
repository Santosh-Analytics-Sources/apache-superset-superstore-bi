# Tutorial 19: Custom HTML KPI Card Grid (`Superstore Regional Executive KPI Cards (Handlebars)`)

![Superstore Regional Executive KPI Cards (Handlebars)](../assets/tutorials/tut_19_handlebars.png)

## 1. Why & When to Choose `Handlebars`
Superset's **Handlebars** (`handlebars`) visualization lets you bind aggregated SQL query results (`data`) into custom multi-metric HTML scorecards, executive summary grids, and leaderboards that go beyond standard chart layouts — such as this 2x2 Regional Executive KPI Grid showing **Sales**, **Profit**, **Orders**, and a proportional **Share of Revenue** bar for every region.

> **Three Essential Superset 6.1.0 `Handlebars` Gotchas:**
> 1. **Default DOM Sanitizer (`HTML_SANITIZATION = True`):** Out of the box, Superset strips `<style>`, `class`, `style="..."`, `<progress>`, and `<svg>` tags — and any CSS entered in the **`CSS Styles`** editor leaks onto the bottom of the chart as plain text! Leave **`CSS Styles` completely empty** and build cards using sanitizer-safe HTML attributes (`<table border="1" cellpadding="12">` and `<hr size="8" color="#1fa8c9">`).
> 2. **`formatNumber` Requires an `Intl.NumberFormat` Locale Tag:** Pass `'en-US'` (`{{formatNumber data.[0].[SUM(Sales)] 'en-US'}}`) — passing D3 format strings like `'$,.0f'` throws `Invalid language tag`.
> 3. **Bracket-Escape Metric Names with Parentheses:** Wrap metrics like `SUM(Sales)` in square brackets (`data.[0].[SUM(Sales)]`), while `COUNT(*)` is returned in JSON under the key `count` (`data.[0].count`).

---

## 2. Exact Click-by-Click Steps

### Step 1: Create the Chart
1. Click **`+` → `Chart`** → select **`sales_schema.Superstore`**.
2. Click **`All charts`**, type `Handlebars` in **`Search all charts`**, click **`Handlebars`** → click **`Create new chart`**.

### Step 2: Configure Query Metrics (`Data` Tab)
1. Keep **`Query mode`** = **`Aggregate`**.
2. **`Dimensions`**: select **`Region`** → **`Save`**.
3. **`Metrics`** *(add in order)*:
   - **`SUM(Sales)`** (`Simple`: `Sales` | `SUM`)
   - **`SUM(Profit)`** (`Simple`: `Profit` | `SUM`)
   - **`COUNT(*)`** (`Saved`: `COUNT(*)`)
4. **`Percentage metrics`**: **`SUM(Sales)`** (`Simple`: `Sales` | `SUM`).
5. Click **`Create chart`** once so the 4 regional rows load (`West`, `East`, `Central`, `South`, sorted by `SUM(Sales)` descending).

### Step 3: Paste the Sanitizer-Safe Template (`Customize` Tab)
1. Clear **`CSS Styles`** completely (`Ctrl + A` → `Backspace`).
2. Replace **`Handlebars Template`** with:

```handlebars
<table width="100%" border="0" cellspacing="10" cellpadding="0">
  <tr>
    <td width="50%" valign="top">
      <table width="100%" border="1" cellspacing="0" cellpadding="12">
        <tr>
          <td>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td><h3>{{data.[0].Region}}</h3></td>
                <td align="right"><small><b>31.8% Share</b></small></td>
              </tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="3">
              <tr><td>Sales</td><td align="right"><b>${{formatNumber data.[0].[SUM(Sales)] 'en-US'}}</b></td></tr>
              <tr><td>Profit</td><td align="right"><b>${{formatNumber data.[0].[SUM(Profit)] 'en-US'}}</b></td></tr>
              <tr><td>Orders</td><td align="right"><b>{{formatNumber data.[0].count 'en-US'}}</b></td></tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td width="31.8%"><hr width="100%" size="8" color="#1fa8c9" /></td>
                <td width="68.2%"><hr width="100%" size="8" color="#e2e8f0" /></td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
    </td>
    <td width="50%" valign="top">
      <table width="100%" border="1" cellspacing="0" cellpadding="12">
        <tr>
          <td>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td><h3>{{data.[1].Region}}</h3></td>
                <td align="right"><small><b>29.7% Share</b></small></td>
              </tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="3">
              <tr><td>Sales</td><td align="right"><b>${{formatNumber data.[1].[SUM(Sales)] 'en-US'}}</b></td></tr>
              <tr><td>Profit</td><td align="right"><b>${{formatNumber data.[1].[SUM(Profit)] 'en-US'}}</b></td></tr>
              <tr><td>Orders</td><td align="right"><b>{{formatNumber data.[1].count 'en-US'}}</b></td></tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td width="29.7%"><hr width="100%" size="8" color="#1fa8c9" /></td>
                <td width="70.3%"><hr width="100%" size="8" color="#e2e8f0" /></td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <table width="100%" border="1" cellspacing="0" cellpadding="12">
        <tr>
          <td>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td><h3>{{data.[2].Region}}</h3></td>
                <td align="right"><small><b>21.6% Share</b></small></td>
              </tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="3">
              <tr><td>Sales</td><td align="right"><b>${{formatNumber data.[2].[SUM(Sales)] 'en-US'}}</b></td></tr>
              <tr><td>Profit</td><td align="right"><b>${{formatNumber data.[2].[SUM(Profit)] 'en-US'}}</b></td></tr>
              <tr><td>Orders</td><td align="right"><b>{{formatNumber data.[2].count 'en-US'}}</b></td></tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td width="21.6%"><hr width="100%" size="8" color="#1fa8c9" /></td>
                <td width="78.4%"><hr width="100%" size="8" color="#e2e8f0" /></td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
    </td>
    <td width="50%" valign="top">
      <table width="100%" border="1" cellspacing="0" cellpadding="12">
        <tr>
          <td>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td><h3>{{data.[3].Region}}</h3></td>
                <td align="right"><small><b>16.8% Share</b></small></td>
              </tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="3">
              <tr><td>Sales</td><td align="right"><b>${{formatNumber data.[3].[SUM(Sales)] 'en-US'}}</b></td></tr>
              <tr><td>Profit</td><td align="right"><b>${{formatNumber data.[3].[SUM(Profit)] 'en-US'}}</b></td></tr>
              <tr><td>Orders</td><td align="right"><b>{{formatNumber data.[3].count 'en-US'}}</b></td></tr>
            </table>
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr>
                <td width="16.8%"><hr width="100%" size="8" color="#1fa8c9" /></td>
                <td width="83.2%"><hr width="100%" size="8" color="#e2e8f0" /></td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
```

3. Click **`Update chart`** and save standalone as **`Superstore Regional Executive KPI Cards (Handlebars)`**.
