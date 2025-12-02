{{ config(materialized='table') }}

WITH posts AS (
    SELECT
        post_timestamp,
        platform,
        content,
        sentiment
    FROM {{ ref('stg_social_media') }}
),

sentiment_lookup AS (
    SELECT *
    FROM {{ ref('sentiment_mapping') }}
)

SELECT
    p.post_timestamp,
    p.platform,
    p.content,
    p.sentiment,
    COALESCE(m.score, 0) AS sentiment_score
FROM posts p
LEFT JOIN sentiment_lookup m 
    ON LOWER(p.sentiment) = LOWER(m.sentiment);
