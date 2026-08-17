{{ config(materialized='table') }}

select
    job_function_id,
    base_name,
    category,
    is_active,
    level,
    track,
    seniority_level,
    seniority_index,
    created_at,
    updated_at
from {{ ref('stg_job_functions') }}