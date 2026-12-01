{{ config(materialized='table') }}

select
  distinct
  null::text as "study_study_id",
  contact::text as "contact_id"
from {{ ref('cmg_src_study_principal_investigator') }}