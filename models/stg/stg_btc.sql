{{
    config(
        materialized='incremental',
        unique_key='HASH_KEY',
        incremental_strategy='merge'
    )
}}

WITH CTE AS (
    SELECT *
    FROM {{source('BTC','BTC')}}
)

SELECT *
FROM CTE
{% if is_incremental() %}

where BLOCK_TIMESTAMP >= (select max(BLOCK_TIMESTAMP) from {{ this }} )

{% endif %}