{{
    config(
        materialized='view',
        tags=['mv'],
        docs={'node_color': '#99C297'}
    )
}}

SELECT 
    date,
    campaign_id,
    sum(a_amount) as amount
FROM {{ source('mdb_events', 'events_local') }}
GROUP BY date, campaign_id