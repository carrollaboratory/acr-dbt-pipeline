select distinct
    subject_gid::text as "subject_id",
    {{ concept_or_source('subject_type_concept_curie', ['subject_type_source']) }}::text as "subject_type",
    {{ concept_or_source('organism_type_concept_curie', ['organism_type_source']) }}::text as "organism_type",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_subject') }}
where subject_id is not null
