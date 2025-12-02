{% snapshot snap_customers %}
    {{
        config(
            target_schema='TRANSFORMED_SNAPSHOT',
            unique_key='customer_id',
            strategy='timestamp',
            updated_at='signup_date'
        )
    }}

    SELECT
        customer_id,
        customer_name,
        email,
        location,
        signup_date
    FROM {{ ref('stg_customers') }}

{% endsnapshot %}


