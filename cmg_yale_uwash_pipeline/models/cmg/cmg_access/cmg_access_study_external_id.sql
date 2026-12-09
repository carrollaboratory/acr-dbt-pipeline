select
  study_study_id::text as "study_study_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_study_external_id') }}
