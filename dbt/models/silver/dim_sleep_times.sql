SELECT
    id,
    datetime AS current_end,
    COALESCE(
        LAG(datetime, 1) OVER (ORDER BY datetime),
        (SELECT datetime FROM {{ ref('watch_data', 'stg_sleep_stage') }} ORDER BY datetime LIMIT 1)
    ) AS last_end
FROM {{ ref('watch_data', 'stg_sleep_stats') }}
