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
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    r.datetime > t.last_end
    AND r.datetime <= t.current_end
