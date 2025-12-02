{{ config(materialized='view') }}

SELECT
    TO_TIMESTAMP_NTZ(timestamp) AS social_timestamp,
    platform,
    content,
    sentiment
FROM {{ source('star_designs_raw', 'SOCIAL_MEDIA') }}
