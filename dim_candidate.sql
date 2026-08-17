{{ config(materialized='table') }}

select
    candidate_id,
    primary_skill_id,
    staffing_status,
    english_level,
    job_function_id,
    created_at,
    updated_at
from {{ ref('stg_candidate') }}