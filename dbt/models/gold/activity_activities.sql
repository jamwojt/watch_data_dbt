SELECT
    sm.id,
    date_trunc('day', sm.start_datetime) AS date,
    sm.start_datetime,
    sm.end_datetime,
    date_diff('second', sm.start_datetime, sm.end_datetime) AS duration_seconds,
    sm.activity_kind,
    ak.name AS activity_name,
    sm._source_file,
    sm._bronze_at,
    sm._silver_at,
    current_timestamp(6) AS _gold_at
FROM
    {{ ref('watch_data', 'silver_base_activity_summary') }} sm
LEFT JOIN
    {{ ref('watch_data', 'dim_activity_name') }} ak
ON
    sm.activity_kind  = ak.id
