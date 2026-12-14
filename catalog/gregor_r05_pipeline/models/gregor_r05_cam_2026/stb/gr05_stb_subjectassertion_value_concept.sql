select
    assertion_id::text as "subjectassertion_assertion_id",
    {{ concept_or_source('value_concept_curie', ['value_concept_source']) }}::text as "value_concept_concept_curie"
from {{ ref('gr05_int_subject_assertions') }}
where {{ concept_or_source('value_concept_curie', ['value_concept_source']) }} is not null
