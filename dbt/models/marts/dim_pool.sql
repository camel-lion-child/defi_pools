
-- Dimension des pools DeFi
-- Grain : un pool par ligne

SELECT
    ROW_NUMBER() OVER (ORDER BY pool_id) AS pool_key,
    pool_id,
    symbol

FROM (
    SELECT
        pool_id,
        MAX(symbol) AS symbol
    FROM {{ ref('int_yield_pools_enriched') }}
    WHERE pool_id IS NOT NULL
    GROUP BY pool_id
) AS pools
