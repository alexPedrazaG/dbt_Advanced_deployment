{{ config(materialized='incremental') }}

select *

from {{ ref('stg_interviews') }}

{% if is_incremental() %}

where updated_at > (
    select max(updated_at)
    from {{ this }}
)

{% endif %}

qualify row_number() over (
    partition by id
    order by updated_at desc
) = 1