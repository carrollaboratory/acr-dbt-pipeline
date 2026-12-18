{{ config(materialized='table') }}

select
    assertion_gid::text as "subjectassertion_assertion_id",
    {{ concept_or_source('term_id_concept_curie', ['concept_source']) }}::text as "concept_concept_curie"
from {{ ref('gr05_int_subject_assertions') }}
where {{ concept_or_source('term_id_concept_curie', ['concept_source']) }} is not null
