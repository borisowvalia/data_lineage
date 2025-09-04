-- {{ config(materialized='distributed_table', tags=['cross']) }}

-- SELECT *
-- FROM {{ source('mdb_requests', 'requests_local') }}
