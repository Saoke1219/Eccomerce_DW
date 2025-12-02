{{ config(materialized='view') }}

SELECT
    CustomerID AS customer_id,
    CustomerName AS customer_name,
    Email AS email,
    Location AS location,
    -- Use TRY_TO_DATE without a format string to handle bad data in source
    TRY_TO_DATE(SignupDate) AS signup_date 
FROM {{ source('star_designs_raw', 'CUSTOMERS') }}
