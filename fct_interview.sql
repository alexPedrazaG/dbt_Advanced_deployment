{{ config(materialized='table') }}

with interview_statuses as (

    select
        id as interview_id,
        candidate_id,
        min(created_at) as interview_created_at,

        min(case when status = 'DRAFT' then updated_at end) as draft_datetime,
        min(case when status = 'REQUESTED' then updated_at end) as requested_datetime,
        min(case when status = 'SCHEDULED' then updated_at end) as scheduled_datetime,
        min(case when status = 'IN_PROGRESS' then updated_at end) as in_progress_datetime,
        min(case when status = 'PENDING_FEEDBACK' then updated_at end) as pending_feedback_datetime,
        min(case when status = 'COMPLETED' then updated_at end) as completed_datetime,
        min(case when status = 'CANCELLED' then updated_at end) as cancelled_datetime

    from {{ ref('stg_interviews') }}

    group by
        id,
        candidate_id
),

candidate_at_interview as (

    select
        i.*,
        c.primary_skill_id,
        c.staffing_status,
        c.english_level,
        c.job_function_id,

        row_number() over (
            partition by i.interview_id
            order by c.updated_at desc
        ) as candidate_version

    from interview_statuses i

    left join {{ ref('dim_candidate') }} c
        on i.candidate_id = c.candidate_id
        and c.updated_at <= i.interview_created_at
),

skill_at_interview as (

    select
        c.*,
        s.name as skill_name,
        s.type as skill_type,
        s.is_active as skill_is_active,

        row_number() over (
            partition by c.interview_id
            order by s.updated_at desc
        ) as skill_version

    from candidate_at_interview c

    left join {{ ref('dim_skill') }} s
        on c.primary_skill_id = s.skill_id
        and s.updated_at <= c.interview_created_at

    where c.candidate_version = 1
),

job_function_at_interview as (

    select
        s.*,
        jf.base_name as job_function_base_name,
        jf.category as job_function_category,
        jf.level as job_function_level,
        jf.track as job_function_track,
        jf.seniority_level,
        jf.seniority_index,

        row_number() over (
            partition by s.interview_id
            order by jf.updated_at desc
        ) as job_function_version

    from skill_at_interview s

    left join {{ ref('dim_job_function') }} jf
        on s.job_function_id = jf.job_function_id
        and jf.updated_at <= s.interview_created_at

    where s.skill_version = 1
)

select
    interview_id,
    candidate_id,
    interview_created_at,

    draft_datetime,
    requested_datetime,
    scheduled_datetime,
    in_progress_datetime,
    pending_feedback_datetime,
    completed_datetime,
    cancelled_datetime,

    datediff(
        minute,
        in_progress_datetime,
        pending_feedback_datetime
    ) as interview_duration,

    datediff(
        minute,
        pending_feedback_datetime,
        completed_datetime
    ) as feedback_delay,

    primary_skill_id,
    skill_name,
    skill_type,
    skill_is_active,

    staffing_status,
    english_level,

    job_function_id,
    job_function_base_name,
    job_function_category,
    job_function_level,
    job_function_track,
    seniority_level,
    seniority_index

from job_function_at_interview

where job_function_version = 1