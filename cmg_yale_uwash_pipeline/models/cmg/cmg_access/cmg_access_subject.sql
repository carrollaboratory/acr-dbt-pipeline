select
  subject_id::text as "subject_id",
  {{ concept_if_valid('subject_type') }}::text as "subject_type",
  {{ concept_if_valid('organism_type') }}::text as "organism_type",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_subject') }}
