select
  accesspolicy_access_policy_id::text as "accesspolicy_access_policy_id",
  data_use_modifier::text as "data_use_modifier"
from {{ ref('gr05_stb_accesspolicy_data_use_modifier') }}
