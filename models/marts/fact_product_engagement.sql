{{ config(materialized='table') }}

WITH base_products AS (
    SELECT * 
    FROM {{ ref('dim_products') }}
),

reviews AS (
    SELECT * 
    FROM {{ ref('dim_product_reviews') }}
),

sentiment AS (
    SELECT *
    FROM {{ ref('dim_product_sentiment') }}
)

SELECT
    bp.product_sk,
    bp.product_id,
    bp.product_name,
    bp.category,

    -- from reviews
    COALESCE(r.avg_rating, 0) AS avg_rating,
    COALESCE(r.review_count, 0) AS review_count,

    -- from sentiment
    COALESCE(AVG(s.sentiment_score), 0) AS avg_sentiment_score

FROM base_products bp
LEFT JOIN reviews r ON bp.product_id = r.product_id
LEFT JOIN sentiment s ON bp.product_name = s.content
GROUP BY bp.product_sk, bp.product_id, bp.product_name, bp.category, r.avg_rating, r.review_count;
