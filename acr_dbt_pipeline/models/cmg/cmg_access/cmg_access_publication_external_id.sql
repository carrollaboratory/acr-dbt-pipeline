select
  publication_id::integer as "publication_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_publication_external_id') }}
