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
