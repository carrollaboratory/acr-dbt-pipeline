select
  study_study_id::text as "study_study_id",
  funding_source::text as "funding_source"
from {{ ref('cmg_stb_study_funding_source') }}
