{{ config(materialized='table') }}

SELECT
    p.product_id,
    p.product_name,
    COALESCE(AVG(r.rating), 0) AS avg_rating,
    COUNT(r.review_text) AS review_count
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_reviews') }} r
    ON p.product_id = r.product_id
GROUP BY 
    p.product_id, 
    p.product_name;
