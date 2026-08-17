select
    cast(_OFFSET as bigint) as offset,
    cast(JOB_FUNCTION_ID as varchar) as job_function_id,
    cast(BASE_NAME as varchar) as base_name,
    cast(CATEGORY as varchar) as category,
    cast(IS_ACTIVE as boolean) as is_active,
    cast(LEVEL as varchar) as level,
    cast(TRACK as varchar) as track,
    cast(SENIORITY_LEVEL as varchar) as seniority_level,
    cast(SENIORITY_INDEX as bigint) as seniority_index,
    cast(_CREATED_MICROS as bigint) as created_micros,
    cast(_UPDATED_MICROS as bigint) as updated_micros,
    cast(CREATED_AT as timestamp) as created_at,
    cast(UPDATED_AT as timestamp) as updated_at

from {{ source('raw', 'JOB_FUNCTIONS') }}