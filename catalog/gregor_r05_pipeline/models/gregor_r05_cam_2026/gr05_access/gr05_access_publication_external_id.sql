select
  publication_id::integer as "publication_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_publication_external_id') }}
