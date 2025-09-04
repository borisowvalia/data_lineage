{{
    config(
        primary_key='(date)',
        order_by='(date, campaign_id)',
        ttl='date + toIntervalMonth(2) TO VOLUME "cold", date + toIntervalMonth(6)',
        settings={'index_granularity': '32'},
        materialized='table'
    )
}}

SELECT
    *
FROM {{ ref('mdb_events', 'events__conversion_events_mv') }}