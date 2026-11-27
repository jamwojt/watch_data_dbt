SELECT
    s.id,
    s.datetime,
    s.device_id,
    s.user_id,
    s.sleep_score,
    m.count AS restless_moments,
    s._source_file AS _sleep_stats_source_file,
    m._source_file AS _restless_moments_source_file,
    s._ingested_at AS _sleep_stats_bronze_at,
    m._ingested_at AS _restless_moments_bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_sleep_stats') }} s
JOIN
    {{ ref('watch_data', 'stg_sleep_restless_moments') }} m
ON
    s.datetime = m.datetime
