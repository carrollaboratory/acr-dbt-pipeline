select
  familyrelationship_family_relationship_id::text as "familyrelationship_family_relationship_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_familyrelationship_external_id') }}
