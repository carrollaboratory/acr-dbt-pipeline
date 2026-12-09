select
  accesspolicy_access_policy_id::text as "accesspolicy_access_policy_id",
  data_use_modifier::text as "data_use_modifier"
from {{ ref('cmg_stb_accesspolicy_data_use_modifier') }}
where {{ concept_if_valid('data_use_modifier') }} is not null
