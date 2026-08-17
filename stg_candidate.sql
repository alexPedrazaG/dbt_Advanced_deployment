{{ config(materialized='view') }}

-- depends_on: {{ ref('staging_config') }}

{{ staging_model('CANDIDATES') }}