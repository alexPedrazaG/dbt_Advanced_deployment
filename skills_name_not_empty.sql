select *
from {{ ref('stg_skills') }}
where name is null
   or trim(name) = ''