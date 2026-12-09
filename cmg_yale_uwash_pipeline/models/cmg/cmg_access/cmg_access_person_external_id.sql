select
  person_person_id::text as "person_person_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_person_external_id') }}
