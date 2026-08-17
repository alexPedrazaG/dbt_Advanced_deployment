select
    cast(_OFFSET as bigint) as offset,
    cast(ID as varchar) as id,
    cast(IS_ACTIVE as boolean) as is_active,
    cast(IS_PRIMARY as boolean) as is_primary,
    cast(IS_KEY as boolean) as is_key,
    cast(IS_KEY_REASON as varchar) as is_key_reason,
    cast(TYPE as varchar) as type,
    cast(NAME as varchar) as name,
    cast(URL as varchar) as url,
    cast(PARENT_ID as varchar) as parent_id,
    cast(_CREATED_MICROS as bigint) as created_micros,
    cast(_UPDATED_MICROS as bigint) as updated_micros,
    cast(CREATED_AT as timestamp) as created_at,
    cast(UPDATED_AT as timestamp) as updated_at

from {{ source('raw', 'SKILLS') }}
where NAME is not null
  and trim(NAME) <> ''