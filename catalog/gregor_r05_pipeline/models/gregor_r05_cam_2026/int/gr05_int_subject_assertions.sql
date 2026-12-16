{%- set assertion_descriptor_cols = [
    'source_snapshot_id',
    'datarepo_row_id',
    'participant_id',
    'phenotype_id',
    'raw_concept',
    'presence',
    'mapped_code',
    'mapping_source_system',
    'mapping_source_text'
] -%}
with mapped_source_concepts as (
    {{ map_source_concepts(
        ref('gr05_int_source_concepts'),
        source('gr05_sources', 'mapdragon_annotations_talon')
    ) }}
),
assertion_rows as (
    select
        subject.subject_gid::text as subject_id,
        phenotype.source_snapshot_id::text as source_snapshot_id,
        subject.source_snapshot::text as source_snapshot,
        concat('gr05_', split_part(subject.source_snapshot, '_', 2))::text as source_site,
        subject.consent_group::text as consent_group,
        'term_id'::text as source_column,
        subject.access_policy_gid::text as access_policy_id,
        subject.study_gid::text as study_id,
        coalesce(mapping.mapped_code, mapping.normalized_concept, phenotype.term_id::text)::text as concept_source,
        mapping.mapped_code::text as mapped_code,
        concept.concept_curie::text as concept_curie,
        concept.concept_uri_or_curie::text as concept_uri_or_curie,
        concept.concept_display::text as concept_display,
        concept.concept_definition::text as concept_definition,
        concept.vocabulary_prefix::text as vocabulary_prefix,
        concept.fhir_system::text as fhir_system,
        case
            when phenotype.presence is not null then {{ hardcoded_concept('hpo_present_value') }}
        end::text as value_concept_source,
        phenotype.presence::text as value_source_text,
        null::text as raw_text,
        phenotype.term_id::text as raw_concept,
        null::text as normalized_text,
        mapping.normalized_concept::text as normalized_concept,
        mapping.token_position::integer as token_position,
        mapping.mapping_relation::text as mapping_relation,
        mapping.mapping_source_system::text as mapping_source_system,
        mapping.mapping_source_text::text as mapping_source_text,
        mapping.mapping_lookup_value::text as mapping_lookup_value,
        phenotype.datarepo_row_id::text as datarepo_row_id,
        phenotype.participant_id::text as participant_id,
        phenotype.phenotype_id::text as phenotype_id,
        phenotype.presence::text as presence
    from {{ ref('gr05_main_phenotype') }} as phenotype
    inner join {{ ref('gr05_int_subject') }} as subject
        on subject.source_snapshot_id::text = phenotype.source_snapshot_id::text
        and subject.subject_id::text = phenotype.participant_id::text
    left join mapped_source_concepts as mapping
        on mapping.concept_column = 'term_id'
        and mapping.raw_concept::text = phenotype.term_id::text
    left join {{ ref('gr05_int_concept_metadata') }} as concept
        on concept.source_concept = coalesce(
            mapping.mapped_code,
            mapping.normalized_concept,
            phenotype.term_id::text
        )
),
subject_assertions as (
    select
        {{ generate_md5_global_id(prefix='ob', descriptor=assertion_descriptor_cols) }}::text as assertion_id,
        *
    from assertion_rows
)
select
    assertion.*,
    metadata.concept_curie as value_concept_curie,
    metadata.concept_uri_or_curie as value_concept_uri_or_curie,
    metadata.concept_display as value_concept_display,
    metadata.concept_definition as value_concept_definition,
    metadata.vocabulary_prefix as value_vocabulary_prefix,
    metadata.fhir_system as value_fhir_system
from subject_assertions as assertion
left join {{ ref('gr05_int_concept_metadata') }} as metadata
    on metadata.source_concept = assertion.value_concept_source
