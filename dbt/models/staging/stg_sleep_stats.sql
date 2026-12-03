SELECT
    ROW_NUMBER() OVER (ORDER BY timestamp) AS id,
    CAST(from_unixtime(timestamp / 1000) AS TIMESTAMP(6) WITH TIME ZONE) AS datetime,
    CAST(device_id AS INTEGER) AS device_id,
    CAST(user_id AS INTEGER) AS user_id,
    CAST(sleep_score AS INTEGER) AS sleep_score,
    _source_file,
    CAST(_ingested_at AS TIMESTAMP(6) WITH TIME ZONE) AS _ingested_at
FROM
    {{ source('bronze', 'sleep_stats') }}
WHERE
    _active = true
