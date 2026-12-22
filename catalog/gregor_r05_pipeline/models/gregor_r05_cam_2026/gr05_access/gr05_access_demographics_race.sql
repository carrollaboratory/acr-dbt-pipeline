select
  demographics_subject_id::text as "demographics_subject_id",
  race_concept_curie::text as "race_concept_curie"
from {{ ref('gr05_stb_demographics_race') }}
