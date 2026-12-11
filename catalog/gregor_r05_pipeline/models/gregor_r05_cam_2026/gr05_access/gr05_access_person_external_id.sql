select
  person_person_id::text as "person_person_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_person_external_id') }}
