
-- Test métier : une observation par pool et par date
-- Le test échoue si une combinaison est dupliquée.

SELECT
    date_key,
    pool_key,
    COUNT(*) AS nb_occurrences

FROM {{ ref('fact_yield_daily') }}

GROUP BY
    date_key,
    pool_key

HAVING COUNT(*) > 1
