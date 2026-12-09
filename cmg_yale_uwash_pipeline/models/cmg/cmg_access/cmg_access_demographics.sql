select
  subject_id::text as "subject_id",
  {{ concept_if_valid('sex') }}::text as "sex",
  {{ concept_if_valid('ethnicity') }}::text as "ethnicity",
  age_at_last_vital_status::integer as "age_at_last_vital_status",
  vital_status::text as "vital_status",
  age_at_first_engagement::integer as "age_at_first_engagement",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_demographics') }}
