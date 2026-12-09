select
  mappings.*,
  metadata.* exclude (source_concept)
from {{ source('cmg_enrichment', 'mapdragon_annotations_talon') }} as mappings
left join {{ ref('cmg_int_concept_metadata') }} as metadata
    on metadata.source_concept = mappings.mapped_code
