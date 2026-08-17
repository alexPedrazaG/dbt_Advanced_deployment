{{ config(materialized='table') }}

select
    id as skill_id,
    name,
    type,
    is_active,
    is_primary,
    is_key,
    is_key_reason,
    parent_id,
    url,
    created_at,
    updated_at
from {{ ref('stg_skills') }}