{{ config(
    materialized="incremental",
    unique_key="studentmodulehistoryextended_id",
    incremental_strategy='delete+insert',
    **({
        'views_enabled': false
    } if target.type != 'duckdb' else {})
) }}

{{ stg_openedx_courseware_studentmodulehistoryextended(
    'raw__mitxonline__openedx__mysql__coursewarehistoryextended_studentmodulehistoryextended'
) }}
