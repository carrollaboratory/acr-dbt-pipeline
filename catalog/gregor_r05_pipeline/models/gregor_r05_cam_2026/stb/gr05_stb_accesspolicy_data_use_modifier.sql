select distinct
    access_policy_gid::text as "accesspolicy_access_policy_id",
    {{ concept_or_source('data_use_modifier_concept_curie', ['modifier_duo_code']) }}::text as "data_use_modifier"
from {{ ref('gr05_int_access_policy_modifier') }}
