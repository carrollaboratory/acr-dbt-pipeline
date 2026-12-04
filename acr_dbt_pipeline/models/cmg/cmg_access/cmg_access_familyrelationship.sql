select
  family_relationship_id::text as "family_relationship_id",
  family_member_id::text as "family_member_id",
  {{ concept_if_valid('relation') }}::text as "relation",
  subject_id::text as "subject_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_familyrelationship') }}
