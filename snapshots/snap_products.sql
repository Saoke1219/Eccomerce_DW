{% snapshot snap_products %}
    {{
        config(
            target_schema='TRANSFORMED_SNAPSHOT',
            unique_key='product_id',
            strategy='check',
            check_cols=['product_name', 'unit_price', 'stock', 'category']
        )
    }}

    SELECT
        product_id,
        product_name,
        category,
        stock,
        unit_price
    FROM {{ ref('stg_products') }}

{% endsnapshot %}





