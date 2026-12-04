select
  demographics_subject_id::text as "demographics_subject_id",
  race_concept_curie::text as "race_concept_curie"
from {{ ref('cmg_stb_demographics_race') }}
where {{ concept_if_valid('race_concept_curie') }} is not null
