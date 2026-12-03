WITH tmp_hrv_value AS (
    SELECT
        sleep_id,
        date_trunc('minute', datetime) AS datetime,
        value,
        _source_file,
        _bronze_at,
        _silver_at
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
    st.stress_category,
    hr.heart_rate,
    be._source_file AS _body_energy_source_file,
    be._bronze_at AS _body_energy_bronze_at,
    be._silver_at AS _body_energy_silver_at,
    hrv._source_file AS _hrv_source_file,
    hrv._bronze_at AS _hrv_bronze_at,
    hrv._silver_at AS _hrv_silver_at,
    rr._source_file AS _respiratory_source_file,
    rr._bronze_at AS _respiratory_bronze_at,
    rr._silver_at AS _respiratory_silver_at,
    spo._source_file AS _spo_source_file,
    spo._bronze_at AS _spo_bronze_at,
    spo._silver_at AS _spo_silver_at,
    st._source_file AS _stress_source_file,
    st._bronze_at AS _stress_bronze_at,
    st._silver_at AS _stress_silver_at,
    hr._source_file AS _heart_rate_source_file,
    hr._bronze_at AS _heart_rate_bronze_at,
    hr._silver_at AS _heart_rate_silver_at,
    current_timestamp(6) AS _gold_at
FROM
    {{ ref('watch_data', 'silver_body_energy') }} be
LEFT JOIN
    tmp_hrv_value hrv
ON
    be.datetime >= hrv.datetime
    AND be.datetime < hrv.datetime + INTERVAL '5' MINUTE
LEFT JOIN
    {{ ref('watch_data', 'silver_respiratory_rate') }} rr
ON
    be.datetime = rr.datetime
LEFT JOIN
    {{ ref('watch_data', 'silver_spo2') }} spo
ON
    be.datetime = spo.datetime
LEFT JOIN
    {{ ref('watch_data', 'silver_stress') }} st
ON
    be.datetime = st.datetime
LEFT JOIN
    {{ ref('watch_data', 'silver_heart_rate') }} hr
ON
    be.datetime = hr.datetime
WHERE 
    be.sleep_id IS NOT NULL
    AND hrv.sleep_id IS NOT NULL
