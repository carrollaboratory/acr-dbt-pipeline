select
  family_id::text as "family_id",
  family_type::text as "family_type",
  family_description::text as "family_description",
  {{ concept_if_valid('consanguinity') }}::text as "consanguinity",
  family_study_focus::text as "family_study_focus",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_family') }}
