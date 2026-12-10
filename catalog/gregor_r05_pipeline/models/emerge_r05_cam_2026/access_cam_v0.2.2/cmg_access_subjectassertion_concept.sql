select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  concept_concept_curie::text as "concept_concept_curie"
from {{ ref('cmg_stb_subjectassertion_concept') }}
where {{ concept_if_valid('concept_concept_curie') }} is not null
