SELECT
    t.id AS sleep_id,
    s.datetime,
    s.device_id,
    s.user_id,
    CASE s.stage
        WHEN 0 THEN 'REM'
        WHEN 1 THEN 'light'
        WHEN 2 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                WHEN 4 THEN 'REM'
                ELSE 'deep'
            END
        WHEN 3 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                ELSE 'light'
            END
        WHEN 4 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                ELSE 'light'
            END
    END AS beginning_stage,
    CASE s.stage
        WHEN 0 THEN 'REM'
        WHEN 1 THEN 'light_after_awake'
        WHEN 2 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                WHEN 4 THEN 'REM'
                ELSE 'deep'
            END
        WHEN 3 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                ELSE 'light'
            END
        WHEN 4 THEN
            CASE s.next_stage
                WHEN 1 THEN 'awake'
                ELSE 'light_after_rem'
            END
    END AS substage,
    date_diff('second', s.datetime, LEAD(s.datetime, 1) OVER (ORDER BY s.datetime)) AS stage_duration_seconds,
    s._source_file,
    s._ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_sleep_stage') }} s
LEFT JOIN
    {{ ref('watch_data', 'dim_sleep_times') }} t
ON
    s.datetime > t.last_end AND s.datetime <= t.current_end
