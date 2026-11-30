SELECT
    stg.sleep_id,
    MIN(stg.datetime) AS start_datetime,
    MAX(stg.datetime) AS end_datetime,
    format(
        '%02d:%02d',
        date_diff('hour', MIN(stg.datetime), MAX(stg.datetime)),
        mod(date_diff('minute', MIN(stg.datetime), MAX(stg.datetime)), 60)
    ) AS sleep_time,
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
