select
  encounter_encounter_id::text as "encounter_encounter_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_encounter_external_id') }}
