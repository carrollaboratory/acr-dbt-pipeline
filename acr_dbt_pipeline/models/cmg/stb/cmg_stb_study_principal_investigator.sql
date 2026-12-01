{{ config(materialized='table') }}

select
  null::text as "study_study_id",
  principal_investigator::text as "principal_investigator_id"
from {{ ref('cmg_src_principal_investigator') }}

