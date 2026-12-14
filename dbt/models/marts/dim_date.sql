
-- Dimension des dates
-- Grain : une date par ligne

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::integer AS date_key,
    full_date,
    EXTRACT(YEAR FROM full_date)::smallint AS year,
    EXTRACT(MONTH FROM full_date)::smallint AS month,
    EXTRACT(DAY FROM full_date)::smallint AS day

FROM (
    SELECT DISTINCT
        snapshot_date::date AS full_date
    FROM {{ ref('int_yield_pools_enriched') }}
    WHERE snapshot_date IS NOT NULL
) AS dates
