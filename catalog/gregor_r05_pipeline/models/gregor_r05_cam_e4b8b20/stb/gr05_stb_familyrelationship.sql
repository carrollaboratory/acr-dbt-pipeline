select
    family_relationship_gid::text as "family_relationship_id",
    subject_gid_1::text as "family_member_id",
    relation_concept_curie::text as "relation", 
    subject_gid_2::text as "subject_id",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_family_relationships') }}
