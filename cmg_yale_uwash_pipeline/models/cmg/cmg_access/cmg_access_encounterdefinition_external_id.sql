select
  encounterdefinition_encounter_definition_id::text as "encounterdefinition_encounter_definition_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_encounterdefinition_external_id') }}
