select
  mappings.*,
  metadata.* exclude (source_concept)
from {{ source('gr05_sources', 'mapdragon_annotations_talon') }} as mappings
left join {{ ref('gr05_int_concept_metadata') }} as metadata
    on metadata.source_concept = mappings.mapped_code
