select
  study_study_id::text as "study_study_id",
  program::text as "program"
from {{ ref('cmg_stb_study_program') }}
