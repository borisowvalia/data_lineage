{{ config(materialized='distributed_table', docs={'node_color': '#027592'}) }}

SELECT *
FROM {{ ref('mdb_events', 'events__conversion_events') }}
