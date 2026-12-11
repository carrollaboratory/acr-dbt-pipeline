select
  familyrelationship_family_relationship_id::text as "familyrelationship_family_relationship_id",
  external_id::text as "external_id"
from {{ ref('gr05_stb_familyrelationship_external_id') }}
