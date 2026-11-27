WITH sleep_times AS (
    SELECT
        id,
        datetime AS current_end,
        LAG(datetime, 1) OVER (ORDER BY datetime) AS last_end
    FROM {{ ref('watch_data', 'stg_sleep_stats') }}
)
SELECT
    r.datetime,
    r.device_id,
    r.user_id,
    t.id AS sleep_id,
    r.respiratory_rate,
    r._source_file,
    r._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM 
    {{ ref('watch_data', 'stg_respiratory_rate') }} r
LEFT JOIN
    sleep_times t
ON
    r.datetime > COALESCE(t.last_end, (SELECT datetime FROM {{ ref('watch_data', 'stg_sleep_stage') }} ORDER BY datetime LIMIT 1))
    AND r.datetime <= t.current_end
