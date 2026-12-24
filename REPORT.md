# European Energy Transition — Analytical Report

## 1. Business Context & Objective
This report documents the **European Energy Transition** portfolio project, published on Tableau Public as a three-dashboard suite covering renewable growth, electrification, demand vs. generation balance, and electricity generation mix across Europe. The goal is to pair an executive narrative with granular fuel-level diagnostics so stakeholders can compare long-term decarbonization trends against current country-level generation structures.

## 2. Data Model & Preparation
The workbook relies on two primary CSV sources:
- **`vw_country_year_summary.csv`**: Country-year summary layer supporting aggregate trends, KPIs, emissions, electrification, consumption, and total generation views.
- **`fact_generation_by_source.csv`**: Fuel-level fact layer supporting `Electricity Source` breakdowns, share metrics, and the Country × Source matrix.

### Data Quality & Modeling Guardrails
- **Fresh Workbook Stability**: An earlier connection-heavy `.twb` file was abandoned in favor of a clean rebuild to avoid XML/state corruption and keep source bindings predictable.
- **Outlier Handling (`Net imports`)**: Extreme values such as Luxembourg's `Net imports` share (visible up to `279.6` in the matrix view) flatten color gradients if left unconstrained; color scaling (`Edit Colors` / upper-bound guardrails) and source filtering are used to preserve readability.
- **Aggregation Consistency**: In matrix views, `AVG` is kept consistent across color encoding and labels when inspecting single-year snapshots (e.g., `2025`), while `SUM(Generation Twh)` is used for volume trends and share-of-total calculations.
- **Filter & Date Logic**: `Year` and `Country Name` filters must be checked for cross-sheet alignment before publishing so single-country views (e.g., Italy) are not confused with EU-wide snapshots.

## 3. Dashboard Architecture
1. **Executive Overview** (`01_Executive Overview.png`)
   - High-level KPI cards, renewable vs. emissions trajectories, and EU geographic context.
2. **Electrification, Demand & Renewables** (`02_Electrification, Demand & Renewables.png`)
   - Electrification progress, country/EU renewable rankings, and consumption vs. generation balance.
3. **Generation Mix & Fuel Matrix** (`03_Generation Mix & Fuel Matrix.png`)
   - **Mix Trend by Source**: Time-series evolution by `Electricity Source` (avoiding record-count fields on Color).
   - **Source Share Snapshot**: Ordered horizontal bar breakdown showing volume (`Generation Twh`) and relative share (`% of Total`).
   - **Country Fuel Matrix**: EU country-by-source heatmap (`Square` marks, `AVG(Share Of Generation Pct)`).

## 4. Key Findings & Analytical Takeaways
> Note: Quantitative callouts below should be finalized against the exact published filter state (EU-27 vs. selected countries and latest complete year) before sharing externally.

- **Structural Divergence Across EU Power Systems**: Matrix comparisons highlight sharp national specialization—ranging from nuclear-heavy grids (e.g., France) and hydro/wind-led systems to gas- or import-exposed profiles.
- **Trade & Balance Effects Matter**: `Net imports` can produce shares well above 100% in small or tightly interconnected markets (such as Luxembourg), requiring explicit separation from domestic generation mix narratives.
- **Context-Sensitive Trend Reading**: Filtering `Country Name` changes scale dramatically (e.g., national curves vs. multi-country snapshots), making synchronized header context essential for executive interpretation.

## 5. Limitations & Next Steps
- **Limitations**: Cross-sheet filter states can drift if not explicitly scoped; share percentages on heterogeneous rows should not be averaged blindly across multi-year ranges without weighting.
- **Next Steps**:
  - Add the direct Tableau Public URL for **Electrification, Demand & Renewables** to `README.md`.
  - Commit the SQL view definitions (`sql/`) and any cleaning/validation scripts (`scripts/`) alongside `data/` extracts within GitHub size limits.
  - Lock final verified KPI numbers and 2–3 executive recommendations once all three published views are audited in an incognito session.
