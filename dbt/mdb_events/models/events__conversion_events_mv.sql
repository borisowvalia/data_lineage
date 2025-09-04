{{
    config(
        materialized='view',
        tags=['mv'],
        docs={'node_color': '#99C297'}
    )
}}

SELECT
    date,
    advertiser_id,
    count() as count
FROM {{ source('mdb_events', 'events_local') }}
GROUP BY date, advertiser_id