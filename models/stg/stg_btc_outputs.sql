{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

WITH flattened_outputs AS (
    SELECT 
    tx.hash_key,
    tx.block_number,
    tx.block_timestamp,
    tx.is_coinbase,
    f.value:address::STRING as output_address,
    f.value:value::FLOAT as output_value

    FROM {{ref('stg_btc')}} tx,
    LATERAL FLATTEN(INPUT => OUTPUTS) f

    WHERE f.value:address IS NOT NULL

    {% if is_incremental() %}

    AND tx.block_timestamp >= (select max(block_timestamp) from {{ this }} )

    {% endif %}
)

SELECT *
FROM flattened_outputs