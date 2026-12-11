select
  family_family_id::text as "family_family_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_family_external_id') }}
