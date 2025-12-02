{% snapshot snap_social_sentiment %}
    {{
        config(
            target_schema='TRANSFORMED_SNAPSHOT',
            unique_key="platform || '-' || post_timestamp", 
            strategy='timestamp',
            updated_at='post_timestamp'
        )
    }}

    SELECT
        post_id,
        platform,
        sentiment,
        content,
        post_timestamp
    FROM {{ ref('stg_social_media') }}

{% endsnapshot %}





