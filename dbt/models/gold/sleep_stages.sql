WITH tmp AS(
    SELECT
        sleep_id,
        datetime AS start_datetime,
        LEAD(datetime, 1) OVER (PARTITION BY sleep_id ORDER BY datetime) AS end_datetime,
        beginning_stage AS stage,
        substage,
        stage_duration_seconds,
        _source_file,
        _bronze_at,
        _silver_at
    FROM
        {{ ref('watch_data', 'silver_sleep_stage') }}
)
SELECT
    sleep_id,
    start_datetime,
    end_datetime,
    stage,
    substage,
    stage_duration_seconds,
    _source_file,
    _bronze_at,
    _silver_at,
    current_timestamp(6) AS _gold_at
FROM
    tmp
WHERE
    end_datetime IS NOT NULL
