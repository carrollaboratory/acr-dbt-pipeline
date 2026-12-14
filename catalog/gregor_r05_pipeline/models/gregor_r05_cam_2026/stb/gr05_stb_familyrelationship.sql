select
    family_relationship_id::text as "family_relationship_id",
    family_member_id::text as "family_member_id",
    {{ concept_or_source('relation_concept_curie', ['relation_source']) }}::text as "relation",
    subject_id::text as "subject_id",
    access_policy_id::text as "access_policy_id",
    study_id::text as "study_id"
from {{ ref('gr05_int_family_relationships') }}
