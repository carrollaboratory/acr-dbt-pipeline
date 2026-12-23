select
  study_study_id::text as "study_study_id",
  contact_id::integer as "contact_id"
from {{ ref('gr05_stb_study_contact') }}
