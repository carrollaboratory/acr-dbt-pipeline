select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  value_concept_concept_curie::text as "value_concept_concept_curie"
from {{ ref('cmg_stb_subjectassertion_value_concept') }}
where {{ concept_if_valid('value_concept_concept_curie') }} is not null
  and subjectassertion_assertion_id in (select assertion_id from {{ ref('cmg_access_subjectassertion') }})
