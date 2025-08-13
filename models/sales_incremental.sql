{{ config(
    materialized='incremental',
    unique_key='id'
) }}

SELECT
    id,
    user_id,
    order_date,
    status,
    _etl_loaded_at
FROM {{ source('public', 'sales') }}
{% if is_incremental() %}
    WHERE _etl_loaded_at > (
        SELECT MAX(_etl_loaded_at)
        FROM {{ this }}
    )
{% endif %}
