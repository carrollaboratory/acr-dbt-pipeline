select
  record_id::integer as "record_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_record_external_id') }}
