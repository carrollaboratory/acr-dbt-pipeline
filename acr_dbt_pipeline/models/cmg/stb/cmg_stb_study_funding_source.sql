{{ config(materialized='table') }}

select
  null::text as "study_study_id",
  funding_source::text as "funding_source"
from {{ ref('cmg_src_study_funding_source') }}

