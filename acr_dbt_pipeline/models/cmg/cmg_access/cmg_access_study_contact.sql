select
  study_study_id::text as "study_study_id",
  contact_id::text as "contact_id" -- CAMv0.2.2 dtype: integer
from {{ ref('cmg_stb_study_contact') }}
