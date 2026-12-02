select
  virtualbiorepository_vbr_id::text as "virtualbiorepository_vbr_id",
  contact_id::text as "contact_id" -- CAMv0.2.2 dtype: integer
from {{ ref('cmg_stb_virtualbiorepository_contact') }}
