# European Energy Transition

Interactive multi-dashboard Tableau Public portfolio analyzing renewable growth, electrification, demand/generation balance, and electricity generation mix across Europe.

## Tableau Public & Project Files
- **Live Dashboard — Executive Overview:** https://public.tableau.com/views/EuropeanEnergyTransition_17981338782250/ExecutiveOverview?:language=en-GB&:display_count=n&:origin=viz_share_link
- **Live Dashboard — Electrification, Demand & Renewables:** *add second view link when available*
- **Live Dashboard — Generation Mix & Fuel Matrix:** https://public.tableau.com/views/EuropeanEnergyTransition_17981338782250/GenerationMixFuelMatrix?:language=en-GB&:display_count=n&:origin=viz_share_link
- **Analytical Report:** [Read the Full Analytical Report](REPORT.md)
- **Data Note:** Cleaned CSV extracts (`vw_country_year_summary.csv` and `fact_generation_by_source.csv`) are documented under `data/clean/` when within repository limits; SQL/ETL definitions sit in `sql/`.

## Dashboard Previews

### 01. Executive Overview
![Executive Overview](assets/dashboard_1.png)

### 02. Electrification, Demand & Renewables
![Electrification, Demand & Renewables](assets/dashboard_2.png)

### 03. Generation Mix & Fuel Matrix
![Generation Mix & Fuel Matrix](assets/dashboard_3.png)

## Data Model & Methodology
- `vw_country_year_summary.csv`: country-year aggregates for renewables, emissions, electrification, consumption, and total generation.
- `fact_generation_by_source.csv`: fuel-level detail (`Electricity Source`), share metrics, and Country × Source matrix inputs.
- **Key Guardrails:** `Net imports` outliers (such as Luxembourg) are handled in color scaling/filtering, matrix aggregations stay consistent (`AVG` on color and labels), and `Year` / `Country Name` filters are verified before publishing.

## Repository Structure
```text
├── README.md
├── REPORT.md
├── .gitignore
├── assets/
│   ├── dashboard_1.png
│   ├── dashboard_2.png
│   └── dashboard_3.png
├── data/
│   └── clean/
│       ├── vw_country_year_summary.csv
│       └── fact_generation_by_source.csv
└── sql/
