WITH tmp AS(
    SELECT
        sleep_id,
        datetime AS start_datetime,
        LEAD(datetime, 1) OVER (PARTITION BY sleep_id ORDER BY datetime) AS end_datetime,
        beginning_stage AS stage,
        substage,
        stage_duration_seconds
    FROM
        {{ ref('watch_data', 'silver_sleep_stage') }}
)
SELECT
    sleep_id,
    start_datetime,
    end_datetime,
    stage,
    substage,
    stage_duration_seconds
FROM
    tmp
WHERE
    end_datetime IS NOT NULL
