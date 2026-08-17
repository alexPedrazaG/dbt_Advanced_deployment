select *
from {{ ref('stg_interviews') }}
where status = 'COMPLETED'
  and (
        (media_available = 'true' and media_status != 'DONE')
        or
        (media_available = 'false' and media_status = 'DONE')
      )