
-- Table de faits : rendements quotidiens des pools DeFi
-- Grain : une observation par pool et par date

WITH yields AS (

    SELECT *
    FROM {{ ref('int_yield_pools_enriched') }}

)

SELECT
    d.date_key,
    c.chain_key,
    p.project_key,
    pl.pool_key,

    y.tvl_usd,
    y.apy,
    y.apy_base,
    y.apy_reward

FROM yields y

JOIN {{ ref('dim_date') }} d
    ON y.snapshot_date::date = d.full_date

JOIN {{ ref('dim_chain') }} c
    ON y.chain = c.chain

JOIN {{ ref('dim_project') }} p
    ON y.project = p.project

JOIN {{ ref('dim_pool') }} pl
    ON y.pool_id = pl.pool_id
