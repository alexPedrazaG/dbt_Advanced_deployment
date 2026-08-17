{{ config(materialized='table') }}

{{ latest_staging_model('stg_candidate', 'candidate_id') }}