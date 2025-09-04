{{
    config(
        materialized='view',
        tags=['mv'],
        docs={'node_color': '#99C297'}
    )
}}

SELECT
    toStartOfHour(date) as timestamp,
    pad_id,
    count() as count
FROM {{ source('mdb_requests', 'requests_local') }}
GROUP BY timestamp, pad_id
