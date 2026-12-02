select
  publication_id::text as "publication_id", -- CAMv0.2.2 dtype: integer
  external_id::text as "external_id"
from {{ ref('cmg_stb_publication_external_id') }}
