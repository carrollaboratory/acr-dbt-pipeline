select
  family_membership_id::text as "family_membership_id",
  family_id::text as "family_id",
  subject_id::text as "subject_id",
  {{ concept_if_valid('family_role') }}::text as "family_role",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_familymembership') }}
