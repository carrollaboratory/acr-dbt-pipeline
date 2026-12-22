select
  study_study_id::text as "study_study_id",
  program::text as "program"
from {{ ref('gr05_stb_study_program') }}
