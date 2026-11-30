SELECT
    s.datetime,
    s.device_id,
    s.user_id,
    t.id AS sleep_id,
    s.stress,
    CASE
        WHEN s.stress <= 25 THEN 'relaxed'
        WHEN s.stress <= 50 THEN 'low'
        WHEN s.stress <= 75 THEN 'moderate'
        WHEN s.stress > 75 THEN 'high'
    END AS stress_category,
    s._source_file,
    s._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM 
    {{ ref('watch_data', 'stg_stress') }} s
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    s.datetime > t.last_end
    AND s.datetime <= t.current_end
