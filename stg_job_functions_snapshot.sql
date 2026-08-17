{{ config(materialized='view') }}

select
    *
from {{ source('raw', 'JOB_FUNCTIONS') }}

qualify row_number() over (
    partition by JOB_FUNCTION_ID
    order by UPDATED_AT desc
) = 1