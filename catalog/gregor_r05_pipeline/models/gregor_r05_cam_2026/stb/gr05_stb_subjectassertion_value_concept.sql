select
    assertion_gid::text as "subjectassertion_assertion_id",
    value_concept_source::text as "value_concept_concept_curie"
from {{ ref('gr05_int_subject_assertions') }}
where value_concept_source is not null
