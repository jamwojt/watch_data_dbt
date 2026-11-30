SELECT 
    s.datetime,
    s.device_id,
    s.user_id,
    t.id AS sleep_id,
    s.spo2,
    s._source_file,
    s._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM 
    {{ ref('watch_data', 'stg_spo2') }} s
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    s.datetime > t.last_end
    AND s.datetime <= t.current_end
