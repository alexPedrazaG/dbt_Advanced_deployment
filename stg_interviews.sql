{{ config(materialized='view') }}

select
    cast(_OFFSET as bigint) as offset,
    cast(ID as varchar) as id,
    cast(CANDIDATE_TYPE as varchar) as candidate_type,
    cast(CANDIDATE_ID as varchar) as candidate_id,
    case
      when cast(STATUS as varchar) = 'COMPLETED__' then 'COMPLETED'
      when cast(STATUS as varchar) = '__CANCELLED' then 'CANCELLED'
      else cast(STATUS as varchar)
    end as status,
    cast(INTERVIEWER_ID as varchar) as interviewer_id,
    cast(LOCATION as varchar) as location,
    cast(LOGGED as varchar) as logged,
    cast(MEDIA_AVAILABLE as varchar) as media_available,
    cast(RUN_TYPE as varchar) as run_type,
    cast(TYPE as varchar) as type,
    cast(MEDIA_STATUS as varchar) as media_status,
    cast(INVITE_ANSWER_STATUS as varchar) as invite_answer_status,
    cast(_CREATED_MICROS as bigint) as created_micros,
    cast(_UPDATED_MICROS as bigint) as updated_micros,
    cast(CREATED_AT as timestamp) as created_at,
    cast(UPDATED_AT as timestamp) as updated_at

from {{ source('raw', 'INTERVIEWS') }}