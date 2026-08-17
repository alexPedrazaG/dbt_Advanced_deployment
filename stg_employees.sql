{{ config(materialized='ephemeral') }}

select
    cast(_OFFSET as bigint) as offset,
    cast(EMPLOYEE_ID as varchar) as employee_id,
    cast(JOB_FUNCTION_ID as varchar) as job_function_id,
    cast(PRIMARY_SKILL_ID as varchar) as primary_skill_id,
    cast(PRODUCTION_CATEGORY as varchar) as production_category,
    cast(EMPLOYMENT_STATUS as varchar) as employment_status,
    cast(ORG_CATEGORY as varchar) as org_category,
    cast(ORG_CATEGORY_TYPE as varchar) as org_category_type,
    cast(WORK_START_MICROS as bigint) as work_start_micros,
    cast(WORK_END_MICROS as bigint) as work_end_micros,
    cast(IS_ACTIVE as boolean) as is_active,
    cast(_CREATED_MICROS as bigint) as created_micros,
    cast(_UPDATED_MICROS as bigint) as updated_micros,
    cast(CREATED_AT as timestamp) as created_at,
    cast(UPDATED_AT as timestamp) as updated_at

from {{ source('raw', 'EMPLOYEES') }}