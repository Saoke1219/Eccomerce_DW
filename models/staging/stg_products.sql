{{ config(materialized='view') }}

SELECT
    ProductID AS product_id,
    ProductName AS product_name,
    Category AS category,
    TRY_CAST(Stock AS INTEGER) AS stock,
    TRY_CAST(REPLACE(REPLACE(UnitPrice, '$',''), ',', '') AS FLOAT) AS unit_price
FROM {{ source('star_designs_raw', 'PRODUCTS') }}
