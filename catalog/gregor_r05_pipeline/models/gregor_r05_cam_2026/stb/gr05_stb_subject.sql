select distinct
    subject_gid::text as "subject_id",
    subject_type::text as "subject_type",
    organism_type::text as "organism_type",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_subject') }}
