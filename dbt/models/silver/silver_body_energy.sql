SELECT
    e.datetime,
    e.device_id,
    e.user_id,
    t.id AS sleep_id,
    e.energy,
    e._source_file,
    e._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_body_energy') }} e
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    e.datetime > t.last_end
    AND e.datetime <= t.current_end

