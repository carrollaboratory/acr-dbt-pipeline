select
    family_membership_id::text as "family_membership_id",
    family_id::text as "family_id",
    subject_id::text as "subject_id",
    family_role::text as "family_role",
    access_policy_id::text as "access_policy_id",
    study_id::text as "study_id"
from {{ ref('gr05_int_family_membership') }}
