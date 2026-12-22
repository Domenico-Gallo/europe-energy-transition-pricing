CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS staging.stg_ember_electrification (
    year INT,
    country_code TEXT,
    country_or_region TEXT,
    sector_name TEXT,
    parent_sector_name TEXT,
    fuel TEXT,
    consumption_twh NUMERIC,
    share_of_consumption_pct NUMERIC
);

CREATE TABLE IF NOT EXISTS staging.stg_ember_generation_yearly (
    area TEXT,
    iso_3_code TEXT,
    year INT,
    area_type TEXT,
    electricity_source TEXT,
    is_aggregated_source BOOLEAN,
    generation_twh NUMERIC,
    generation_yoy_change_twh NUMERIC,
    generation_yoy_change_pct NUMERIC,
    share_of_generation_pct NUMERIC,
    share_of_generation_yoy_change_pp NUMERIC,
    emissions_mtco2e NUMERIC,
    emissions_yoy_change_mtco2e NUMERIC,
    emissions_yoy_change_pct NUMERIC,
    share_of_emissions_pct NUMERIC,
    emissions_intensity_gco2e_per_kwh NUMERIC,
    continent TEXT,
    ember_region TEXT,
    eu_member BOOLEAN,
    oecd_member BOOLEAN,
    g20_member BOOLEAN,
    g7_member BOOLEAN,
    asean_member BOOLEAN
);
