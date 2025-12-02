{{ config(materialized='table') }}

WITH base AS (
    SELECT 
        o.order_id,
        o.order_timestamp,
        o.customer_id,
        o.product_id,
        o.quantity,
        o.total_amount,
        o.payment_method
    FROM {{ ref('stg_orders') }} o
),

customer_dim AS (
    SELECT 
        customer_id,
        customer_sk,
        customer_name
    FROM {{ ref('dim_customers') }}
),

product_dim AS (
    SELECT
        product_id,
        product_sk,
        product_name,
        category
    FROM {{ ref('dim_products') }}
),

payment_map AS (
    SELECT *
    FROM {{ ref('payment_methods') }}
)

SELECT
    b.order_id,
    b.order_timestamp,

    -- Surrogate Keys
    cd.customer_sk,
    pd.product_sk,

    -- Natural Keys
    b.customer_id,
    b.product_id,

    -- Lookup Attributes
    cd.customer_name,
    pd.product_name,
    pd.category,

    b.quantity,
    b.total_amount,
    b.payment_method,
    COALESCE(pm.category, 'Other') AS payment_group

FROM base b
LEFT JOIN customer_dim cd ON b.customer_id = cd.customer_id
LEFT JOIN product_dim pd ON b.product_id = pd.product_id
LEFT JOIN payment_map pm ON b.payment_method = pm.payment_method;


