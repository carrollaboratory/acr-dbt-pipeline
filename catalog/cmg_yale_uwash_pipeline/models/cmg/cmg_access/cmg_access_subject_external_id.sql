select
  subject_subject_id::text as "subject_subject_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_subject_external_id') }}
