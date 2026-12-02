select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_subjectassertion_external_id') }}
