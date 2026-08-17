{% snapshot job_functions_snapshot %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='JOB_FUNCTION_ID',
        strategy='timestamp',
        updated_at='UPDATED_AT',
        hard_deletes='invalidate'
    )
}}

select *
from {{ ref('stg_job_functions_snapshot') }}

{% endsnapshot %}