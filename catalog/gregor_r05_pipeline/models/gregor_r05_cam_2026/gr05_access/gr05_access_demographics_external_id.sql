select
  demographics_subject_id::text as "demographics_subject_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_demographics_external_id') }}
