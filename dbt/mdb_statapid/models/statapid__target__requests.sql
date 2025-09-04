{{
    config(
        materialized='distributed_table',
        docs={'node_color': '#027592'}
    )
}}

SELECT *
FROM {{ source('mdb_requests', 'requests_local') }}
