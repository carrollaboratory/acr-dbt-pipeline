select distinct
  family_gid::text as "family_family_id",
  {{ source_identifier_uri('family_id', 'study', 'family') }}::text as "external_id"
from {{ ref('gr05_int_family') }}
where family_id is not null
