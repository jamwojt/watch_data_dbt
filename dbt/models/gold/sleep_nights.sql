SELECT
    stg.sleep_id,
    MIN(stg.datetime) AS start_datetime,
    MAX(stg.datetime) AS end_datetime,
    date_diff('second', MIN(stg.datetime), MAX(stg.datetime)) AS sleep_time_seconds,
    sts.sleep_score,
    sts.restless_moments,
    sts._sleep_stats_source_file AS _stats_source_file,
    sts._sleep_stats_bronze_at AS _stats_bronze_at,
    sts._restless_moments_source_file AS _stats_restless_source_file,
    sts._restless_moments_bronze_at AS _stats_restless_bronze_at,
    sts._silver_at AS _stats_silver_at,
    stg._source_file AS _stage_source_file,
    stg._bronze_at AS _stage_bronze_at,
    stg._silver_at AS _stage_silver_at,
    current_timestamp(6) AS _gold_at
FROM
    {{ ref('watch_data', 'silver_sleep_stage') }} stg
LEFT JOIN
    {{ ref('watch_data', 'silver_sleep_stats') }} sts
ON
    stg.sleep_id = sts.id
WHERE
    sleep_id IS NOT NULL
GROUP BY
    sleep_id,
    sleep_score,
    restless_moments, 
    sts.sleep_score,
    sts.restless_moments,
    sts._sleep_stats_source_file,
    sts._sleep_stats_bronze_at,
    sts._restless_moments_source_file,
    sts._restless_moments_bronze_at,
    sts._silver_at,
    stg._source_file,
    stg._bronze_at,
    stg._silver_at
