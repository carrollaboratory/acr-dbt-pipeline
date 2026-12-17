{%- set assertion_descriptor_cols = [
    'phenotype.source_snapshot_id',
    'phenotype.datarepo_row_id',
    'phenotype.subject_id',
    'phenotype.phenotype_id',
    'phenotype.term_id',
    'phenotype.presence',
    'presence.affected_status_mapped_code'
] -%}
with presence_mappings as (
  select
    source_text as presence,
    mapped_code as affected_status_mapped_code
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/presence'
),
term_id_mappings as (
  select 
    concept_curie as term_id_concept_curie, 
    display as  term_id_concept_display,
    definition as  term_id_concept_definition, 
    vocabulary_prefix as term_id_vocabulary_prefix,
    from {{ ref('gr05_int_concepts') }}
  where concept_curie in (
    select distinct term_id,
    from {{ ref('gr05_main_phenotype') }}
    where term_id is not null)
)

    select
        {{ generate_md5_global_id(prefix='ob', descriptor=assertion_descriptor_cols) }}::text as assertion_gid,
        {{ generate_descriptor_for_analysis(prefix='ob', descriptor=assertion_descriptor_cols) }}::text as assertion_id_descriptor,
        phenotype.*,
        term_id_mappings.*,
        subject_gid,
        consent_group,
        access_policy_gid,
        study_gid,
        phenotype.term_id::text as concept_source,
        affected_status_mapped_code::text as value_concept_source,
        phenotype.presence::text as value_source_text,
        phenotype.term_id::text as raw_text
    from {{ ref('gr05_main_phenotype') }} as phenotype
    left join presence_mappings as presence
        using(presence)
    left join term_id_mappings
        on term_id_mappings.term_id_concept_curie = phenotype.term_id
    inner join {{ ref('gr05_int_subject') }} as subject
        on subject.source_snapshot_id::text = phenotype.source_snapshot_id::text
        and subject.subject_id::text = phenotype.subject_id::text
