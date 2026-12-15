with mapped_source_concepts as (
    {{ map_source_concepts(
        ref('gr05_int_source_concepts'),
        source('gr05_sources', 'mapdragon_annotations_talon')
    ) }}
)
select distinct
    phenotype.datarepo_row_id::text as datarepo_row_id,
    phenotype.participant_id::text as participant_id,
    phenotype.source_snapshot::text as source_snapshot,
    phenotype.source_snapshot_id::text as source_snapshot_id,
    phenotype.phenotype_id::text as phenotype_id,
    phenotype.presence::text as presence,
    phenotype.term_id::text as raw_concept,
    source.normalized_concept::text as normalized_concept,
    source.token_position::integer as token_position,
    source.source_datasets,
    coalesce(
        source.mapped_code,
        source.normalized_concept,
        phenotype.term_id::text
    )::text as concept_source,
    metadata.concept_curie::text as concept_curie,
    metadata.concept_uri_or_curie::text as concept_uri_or_curie,
    metadata.concept_display::text as concept_display,
    metadata.concept_definition::text as concept_definition,
    metadata.vocabulary_prefix::text as vocabulary_prefix,
    metadata.fhir_system::text as fhir_system,
    source.mapping_relation::text as mapping_relation,
    source.mapping_source_system::text as mapping_source_system,
    source.mapping_source_text::text as mapping_source_text,
    source.mapping_lookup_value::text as mapping_lookup_value,
    source.mapped_code::text as mapped_code,
    source.mapped_display::text as mapped_display,
    source.mapped_system::text as mapped_system,
    source.mapping_table_id::text as mapping_table_id
from {{ ref('gr05_main_phenotype') }} as phenotype
left join mapped_source_concepts as source
    on source.concept_column = 'term_id'
    and source.raw_concept::text = phenotype.term_id::text
left join {{ ref('gr05_int_concept_metadata') }} as metadata
    on metadata.source_concept = coalesce(
        source.mapped_code,
        source.normalized_concept,
        phenotype.term_id::text
    )
