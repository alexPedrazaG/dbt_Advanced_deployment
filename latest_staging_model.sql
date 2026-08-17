{% macro latest_staging_model(model_name, unique_key) %}

select *

from {{ ref(model_name) }}

qualify row_number() over (
    partition by {{ unique_key }}
    order by updated_at desc
) = 1

{% endmacro %}