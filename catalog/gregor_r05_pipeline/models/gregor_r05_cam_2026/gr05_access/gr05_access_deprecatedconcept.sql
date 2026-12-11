select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  deprecation_type::text as "deprecation_type",
  replacement_curie::text as "replacement_curie"
from {{ ref('gr05_stb_deprecatedconcept') }}
