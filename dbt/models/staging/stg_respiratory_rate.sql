select
    CAST(from_unixtime(timestamp / 1000) AS TIMESTAMP(6) WITH TIME ZONE) AS datetime,
    cast(device_id as integer) as device_id,
    cast(user_id as integer) as user_id,
    cast(respiratory_rate as integer) as respiratory_rate,
    _source_file,
    CAST(_ingested_at AS TIMESTAMP(6) WITH TIME ZONE) AS _ingested_at
from 
    {{ source('bronze', 'respiratory_rate') }}
WHERE
    _active = true
