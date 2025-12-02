{{ config(materialized='view') }}

SELECT
    OrderID AS order_id,
    TO_TIMESTAMP_NTZ(OrderDate) AS order_timestamp,
    CustomerID AS customer_id,
    ProductID AS product_id,
    TRY_CAST(Quantity AS INTEGER) AS quantity,
    TRY_CAST(TotalAmount AS FLOAT) AS total_amount,
    PaymentMethod AS payment_method
FROM {{ source('star_designs_raw', 'ORDERS') }}
