select
  virtualbiorepository_vbr_id::text as "virtualbiorepository_vbr_id",
  contact_id::integer as "contact_id"
from {{ ref('gr05_stb_virtualbiorepository_contact') }}
