SELECT
    stg.sleep_id,
    MIN(stg.datetime) AS start_datetime,
    MAX(stg.datetime) AS end_datetime,
    date_diff('second', MIN(stg.datetime), MAX(stg.datetime)) AS sleep_time_seconds,
    sts.sleep_score,
    sts.restless_moments,
    MIN(det.body_energy) AS start_body_energy,
    MAX(det.body_energy) AS end_body_energy,
    MIN(det.hrv_value) AS min_hrv,
    MAX(det.hrv_value) AS max_hrv,
    AVG(det.hrv_value) AS mean_hrv,
    MIN(det.respiratory_rate) AS min_respiratory_rate,
    MAX(det.respiratory_rate) AS max_respiratory_rate,
    AVG(det.respiratory_rate) AS mean_respiratory_rate,
    MIN(det.spo2) AS min_spo2,
    MAX(det.spo2) AS max_spo2,
    AVG(det.spo2) AS mean_spo2,
    MIN(det.stress) AS min_stress,
    MAX(det.stress) AS max_stress,
    AVG(det.stress) AS mean_stress,
    MIN(det.heart_rate) AS min_heart_rate,
    MAX(det.heart_rate) AS max_heart_rate,
    AVG(det.heart_rate) AS mean_heart_rate,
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
LEFT JOIN
    {{ ref('watch_data', 'sleep_details') }} det
ON
    stg.sleep_id = det.sleep_id
WHERE
    stg.sleep_id IS NOT NULL
GROUP BY
    stg.sleep_id,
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
