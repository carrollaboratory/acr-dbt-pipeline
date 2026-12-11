select
  study_study_id::text as "study_study_id",
  principal_investigator_id::integer as "principal_investigator_id"
from {{ ref('gr05_stb_study_principal_investigator') }}
