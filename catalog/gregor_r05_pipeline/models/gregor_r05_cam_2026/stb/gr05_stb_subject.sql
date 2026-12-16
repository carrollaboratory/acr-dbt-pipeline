select distinct
    subject_gid::text as "subject_id",
    null as "subject_type",
    null as "organism_type",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_subject') }}
where subject_id is not null
