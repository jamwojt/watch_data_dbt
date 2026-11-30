SELECT
    h.datetime,
    h.device_id,
    h.user_id,
    t.id AS sleep_id,
    h.heart_rate,
    h._source_file,
    h._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM 
    {{ ref('watch_data', 'stg_heart_rate_resting') }} h
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    h.datetime > t.last_end
    AND h.datetime <= t.current_end
