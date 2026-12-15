{%- set concept_sources = {
    ref('gr05_main_phenotype'): [
        {
            'concept_column': 'term_id',
            'dataset_column': 'source_snapshot'
        }
    ]
} -%}

with source_inventory as (
    {{ extract_source_concepts(concept_sources) }}
)
select
    inventory.*,
    metadata.* exclude (source_concept)
from source_inventory as inventory
left join {{ ref('gr05_int_concept_metadata') }} as metadata
    on metadata.source_concept = inventory.normalized_concept
