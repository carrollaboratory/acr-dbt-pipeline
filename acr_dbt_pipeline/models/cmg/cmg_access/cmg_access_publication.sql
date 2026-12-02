select
  id::text as "id", -- CAMv0.2.2 dtype: integer
  bibliographic_reference::text as "bibliographic_reference",
  website::text as "website",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_publication') }}
