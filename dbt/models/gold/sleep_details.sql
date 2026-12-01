WITH tmp_hrv_value AS (
    SELECT
        sleep_id,
        date_trunc('minute', datetime) AS datetime,
        value
    FROM
        {{ ref('watch_data', 'silver_hrv_value') }}
)
SELECT
    be.sleep_id,
    be.datetime,
    be.energy AS body_energy,
    hrv.value AS hrv_value,
    rr.respiratory_rate,
    spo.spo2,
    st.stress,
    st.stress_category
FROM
    {{ ref('watch_data', 'silver_body_energy') }} be
LEFT JOIN
    tmp_hrv_value hrv
ON
    be.datetime >= hrv.datetime
    AND be.datetime < hrv.datetime + INTERVAL '5' MINUTE
JOIN
    {{ ref('watch_data', 'silver_respiratory_rate') }} rr
ON
    be.datetime = rr.datetime
JOIN
    {{ ref('watch_data', 'silver_spo2') }} spo
ON
    be.datetime = spo.datetime
JOIN
    {{ ref('watch_data', 'silver_stress') }} st
ON
    be.datetime = st.datetime
