{{ config(materialized='table') }}

select
  null::text as "study_study_id",
  program::text as "program"
from {{ ref('cmg_src_study') }}
