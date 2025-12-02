{{ config(materialized='table') }}

SELECT
    product_id,
    product_name,
    category,
    stock,
    unit_price
FROM {{ ref('stg_products') }}
