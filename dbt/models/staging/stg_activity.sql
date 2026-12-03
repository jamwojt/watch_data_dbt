SELECT
    CAST(from_unixtime(timestamp) AS TIMESTAMP(6) WITH TIME ZONE) as datetime,
    CAST(device_id AS INTEGER) AS device_id,
    CAST(user_id AS INTEGER) AS user_id,
    CAST(raw_intensity AS INTEGER) AS raw_intensity,
    CAST(steps AS INTEGER) AS steps,
    CAST(raw_kind AS INTEGER) AS raw_kind,
    CAST(heart_rate AS INTEGER) AS heart_rate,
    CAST(distance_cm AS INTEGER) AS distance_cm,
    CAST(active_calories AS INTEGER) AS active_calories,
    _source_file,
    CAST(_ingested_at AS TIMESTAMP(6) WITH TIME ZONE) AS _ingested_at
FROM 
    {{ source('bronze', 'activity') }}
WHERE
    _active = true
