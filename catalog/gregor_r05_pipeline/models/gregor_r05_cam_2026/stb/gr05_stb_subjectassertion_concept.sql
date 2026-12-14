{{ config(materialized='table') }}

select
    assertion_id::text as "subjectassertion_assertion_id",
    {{ concept_or_source('concept_curie', ['mapped_code', 'concept_source']) }}::text as "concept_concept_curie"
from {{ ref('gr05_int_subject_assertions') }}
where {{ concept_or_source('concept_curie', ['mapped_code', 'concept_source']) }} is not null
