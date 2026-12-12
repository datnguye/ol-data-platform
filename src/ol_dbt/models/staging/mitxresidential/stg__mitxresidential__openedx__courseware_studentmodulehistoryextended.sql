{{ config(
    materialized="incremental",
    unique_key="studentmodulehistoryextended_id",
    incremental_strategy='delete+insert',
    **({
        'views_enabled': false
    } if target.type != 'duckdb' else {})
) }}

{{ stg_openedx_courseware_studentmodulehistoryextended(
    'raw__mitx__openedx__mysql__coursewarehistoryextended_studentmodulehistoryextended'
    , backfill_raw_table='raw__mitx__openedx__mysql__courseware_studentmodulehistory'
) }}
