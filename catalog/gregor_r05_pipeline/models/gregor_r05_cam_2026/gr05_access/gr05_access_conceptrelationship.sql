select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  target_concept_curie::text as "target_concept_curie",
  relationship_curie::text as "relationship_curie"
from {{ ref('gr05_stb_conceptrelationship') }}
