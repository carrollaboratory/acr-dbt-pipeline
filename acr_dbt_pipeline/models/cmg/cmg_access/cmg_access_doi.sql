select
  do_id::text as "do_id",
  bibliographic_reference::text as "bibliographic_reference",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_doi') }}
