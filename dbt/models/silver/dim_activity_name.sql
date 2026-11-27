SELECT DISTINCT
    activity_kind AS id,
    name
FROM {{ ref('watch_data', 'stg_base_activity_summary') }}
