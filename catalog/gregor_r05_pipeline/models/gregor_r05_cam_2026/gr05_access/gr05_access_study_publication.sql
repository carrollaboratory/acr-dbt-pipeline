select
  study_study_id::text as "study_study_id",
  publication_id::integer as "publication_id"
from {{ ref('gr05_stb_study_publication') }}
