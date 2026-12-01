SELECT
    stg.sleep_id,
    MIN(stg.datetime) AS start_datetime,
    MAX(stg.datetime) AS end_datetime,
    date_DIFF('second', MIN(stg.datetime), MAX(stg.datetime)) AS sleep_time_seconds,
    sts.sleep_score,
    sts.restless_moments
FROM
    lakehouse."watch_data.silver".silver_sleep_stage stg
LEFT JOIN
    lakehouse."watch_data.silver".silver_sleep_stats sts
ON
    stg.sleep_id = sts.id
WHERE
    sleep_id IS NOT NULL
GROUP BY
    sleep_id, sleep_score, restless_moments
