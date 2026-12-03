SELECT
    a.datetime,
    a.device_id,
    a.user_id,
    t.id AS sleep_id,
    a.heart_rate,
    a._source_file,
    a._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_activity') }} a
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    a.datetime > t.last_end
    AND a.datetime <= t.current_end
WHERE
    a.heart_rate <> -1
    AND a.heart_rate <> 0
