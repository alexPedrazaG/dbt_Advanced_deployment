{% macro staging_model(raw_table_name) %}

{% if execute %}

    {% set query %}
        select
            raw_column_name,
            target_column_name,
            target_data_type,
            target_order_num
        from {{ ref('staging_config') }}
        where raw_table_name = '{{ raw_table_name }}'
        order by target_order_num
    {% endset %}

    {% set results = run_query(query) %}

{% endif %}

select

{% if execute %}

    {% for row in results.rows %}
        cast({{ row[0] }} as {{ row[2] }}) as {{ row[1] }}{% if not loop.last %},{% endif %}
    {% endfor %}

{% else %}

    *

{% endif %}

from {{ source('raw', raw_table_name) }}

{% endmacro %}