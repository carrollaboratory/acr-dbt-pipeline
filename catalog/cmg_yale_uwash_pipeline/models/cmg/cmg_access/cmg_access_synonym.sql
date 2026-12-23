select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  display::text as "display",
  display_type::text as "display_type",
  language::text as "language"
from {{ ref('cmg_stb_synonym') }}
