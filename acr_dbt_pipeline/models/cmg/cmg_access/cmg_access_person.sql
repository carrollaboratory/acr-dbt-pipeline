select
  person_id::text as "person_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_person') }}
