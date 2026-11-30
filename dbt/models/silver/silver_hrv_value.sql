SELECT
    t.id AS sleep_id,
    v.datetime,
    v.device_id,
    v.user_id,
    v.VALUE AS value,
    v._source_file,
    v._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_hrv_value') }} v
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    v.datetime > COALESCE(t.last_end, TIMESTAMP '1900-01-01 00:00:00 UTC') AND v.datetime <= t.current_end
