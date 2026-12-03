SELECT
    datetime,
    device_id,
    user_id,
    active_calories,
    _source_file,
    _ingested_at AS _bronze_at,
    current_timestamp(6) AS _silver_at
FROM
    {{ ref('watch_data', 'stg_activity') }}
WHERE
    active_calories <> -1
