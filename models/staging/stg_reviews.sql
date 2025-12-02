{{ config(materialized='view') }}

SELECT
    TO_TIMESTAMP_NTZ(timestamp) AS review_timestamp,
    customer_id,
    product_id,
    TRY_CAST(rating AS INTEGER) AS rating,
    review_text
FROM {{ source('star_designs_raw', 'REVIEWS') }}
