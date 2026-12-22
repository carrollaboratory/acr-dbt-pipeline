select
    family_membership_gid::text as "family_membership_id",
    family_gid::text as "family_id",
    subject_gid::text as "subject_id",
    family_role::text as "family_role",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_family_membership') }}
