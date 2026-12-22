CREATE SCHEMA IF NOT EXISTS analytics;
-- ============================================================================
-- 02_analytics.sql
-- Trasformazione da staging ad analytics per analisi e dashboard Tableau
-- ============================================================================

-- 1. Tabella pulita: Generazione elettrica annuale per singolo Paese e fonte
-- Esclude regioni aggregate (EU, ecc.) e fonti aggregate (Renewables, Total, ecc.)
CREATE TABLE IF NOT EXISTS analytics.fact_generation_by_source AS
SELECT
    iso_3_code AS country_code,
    area AS country_name,
    year,
    electricity_source,
    generation_twh,
    share_of_generation_pct,
    emissions_mtco2e,
    emissions_intensity_gco2e_per_kwh,
    continent,
    eu_member,
    oecd_member
FROM staging.stg_ember_generation_yearly
WHERE area_type = 'Country or economy'
  AND is_aggregated_source = FALSE
  AND iso_3_code IS NOT NULL
  AND year >= 2000;

-- 2. Tabella pulita: Elettrificazione per Paese, anno, settore e fonte
CREATE TABLE IF NOT EXISTS analytics.fact_electrification AS
SELECT
    country_code,
    country_or_region AS country_name,
    year,
    sector_name,
    parent_sector_name,
    fuel,
    consumption_twh,
    share_of_consumption_pct
FROM staging.stg_ember_electrification
WHERE country_code IS NOT NULL
  AND year >= 2000;
