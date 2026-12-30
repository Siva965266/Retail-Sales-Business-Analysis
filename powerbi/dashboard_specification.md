# Power BI dashboard specification — Retail Sales & Business Analysis

## Suggested report pages
1. **Executive Overview** — KPI cards, trend chart, key category/segment breakdown.
2. **Performance Deep Dive** — compare categories, departments, channels, suppliers or regions.
3. **Detail & Diagnostics** — drill-through table, filters and records requiring review.

## Build checklist
- Import the CSV and set data types.
- Create a date table if time analysis is required.
- Define measures explicitly; avoid mixing row-level and aggregate calculations.
- Add slicers relevant to the business question.
- Use clear titles, units, tooltips and accessible contrast.
- Reconcile every KPI with SQL/Python.
- Save the actual `.pbix` file in this folder and export genuine screenshots to `screenshots/`.

## Suggested measures
Choose measures that match this project's business objective. Document numerator, denominator, time window and treatment of nulls for every rate.
