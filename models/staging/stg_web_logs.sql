{{ config(materialized='view') }}

SELECT
    TO_TIMESTAMP_NTZ(timestamp) AS event_timestamp,
    user_id AS customer_id,
    page,
    action
FROM {{ source('star_designs_raw', 'WEB_LOGS') }}
