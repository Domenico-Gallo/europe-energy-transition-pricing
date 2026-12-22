-- ============================================================================
-- 03_views.sql
-- Vista riepilogativa per Paese e Anno (pronta per Tableau)
-- ============================================================================

CREATE OR REPLACE VIEW analytics.vw_country_year_summary AS
WITH gen_summary AS (
    SELECT
        country_code,
        country_name,
        year,
        eu_member,
        SUM(generation_twh) AS total_generation_twh,
        SUM(emissions_mtco2e) AS total_emissions_mtco2e,
        SUM(CASE WHEN electricity_source IN (
            'Solar', 'Onshore wind', 'Offshore wind', 'Hydro', 'Bioenergy', 'Other renewables', 'Geothermal'
        ) THEN generation_twh ELSE 0 END) AS renewable_generation_twh
    FROM analytics.fact_generation_by_source
    GROUP BY country_code, country_name, year, eu_member
),
elec_summary AS (
    SELECT
        country_code,
        year,
        SUM(consumption_twh) AS total_consumption_twh,
        SUM(CASE WHEN fuel = 'Electricity' THEN consumption_twh ELSE 0 END) AS electricity_consumption_twh
    FROM analytics.fact_electrification
    GROUP BY country_code, year
)
SELECT
    g.country_code,
    g.country_name,
    g.year,
    g.eu_member,
    g.total_generation_twh,
    g.renewable_generation_twh,
    ROUND((g.renewable_generation_twh / NULLIF(g.total_generation_twh, 0)) * 100, 2) AS renewable_share_pct,
    g.total_emissions_mtco2e,
    e.total_consumption_twh,
    e.electricity_consumption_twh,
    ROUND((e.electricity_consumption_twh / NULLIF(e.total_consumption_twh, 0)) * 100, 2) AS electrification_rate_pct
FROM gen_summary g
LEFT JOIN elec_summary e
    ON g.country_code = e.country_code
   AND g.year = e.year;
