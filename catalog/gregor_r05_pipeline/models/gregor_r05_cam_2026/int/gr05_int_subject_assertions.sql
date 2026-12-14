{%- set id_descriptor = [
    'subject_id',
    'study_id',
    'source_snapshot_id',
    'source_column',
    'assertion_concept_key',
    'value_concept_source',
    'value_source_text',
    'raw_text',
    'raw_concept',
    'normalized_text',
    'normalized_concept',
    'token_position',
    'uwash_original_text',
    'uwash_split_text',
    'mapping_relation',
    'mapping_source_system',
    'mapping_source_text',
    'mapping_lookup_value'
] -%}
with matched_source_values as (
    -- Match disease, phenotype, and HPO mappings to subjects.
    select
        subject.subject_gid::text as subject_id,
        subject.source_snapshot_id::text as source_snapshot_id,
        subject.access_policy_gid::text as access_policy_id,
        subject.study_gid::text as study_id,
        mapping.source_snapshot::text as source_snapshot,
        mapping.source_site::text as source_site,
        mapping.consent_group::text as consent_group,
        mapping.source_column::text as source_column,
        mapping.raw_text::text as raw_text,
        mapping.raw_concept::text as raw_concept,
        mapping.normalized_text::text as normalized_text,
        mapping.normalized_concept::text as normalized_concept,
        mapping.token_position::integer as token_position,
        mapping.uwash_original_text::text as uwash_original_text,
        mapping.uwash_split_text::text as uwash_split_text,
        mapping.mapping_relation::text as mapping_relation,
        mapping.mapping_source_system::text as mapping_source_system,
        mapping.mapping_source_text::text as mapping_source_text,
        mapping.mapping_lookup_value::text as mapping_lookup_value,
        mapping.mapped_code::text as mapped_code,
        mapping.concept_curie::text as concept_curie,
        mapping.concept_uri_or_curie::text as concept_uri_or_curie,
        mapping.concept_display::text as concept_display,
        mapping.concept_definition::text as concept_definition,
        mapping.vocabulary_prefix::text as vocabulary_prefix,
        mapping.fhir_system::text as fhir_system
    from {{ ref('gr05_int_subject') }} as subject
    inner join {{ ref('gr05_int_mappings') }} as mapping
        on mapping.source_snapshot_id::text = subject.source_snapshot_id::text
        and mapping.source_relation = 'gr05_main_subject'
        and (
            (
                mapping.source_column = 'disease_description'
                and mapping.raw_text::text is not distinct from subject.disease_description::text
                and (
                    mapping.raw_concept::text is not distinct from subject.disease_id::text
                    or mapping.uwash_split_text is not null
                )
            )
            or (
                mapping.source_column = 'phenotype_description'
                and mapping.raw_text::text is not distinct from subject.phenotype_description::text
            )
            or (
                mapping.source_column = 'hpo_present'
                and mapping.raw_concept::text is not distinct from subject.hpo_present::text
            )
        )
    where subject.subject_id is not null
),
subject_assertion_records as (
    -- Preserve each mapped assertion and status value on its disease limitation.
    select
        subject_id,
        source_snapshot_id,
        source_snapshot,
        source_site,
        consent_group,
        source_column,
        access_policy_id,
        study_id,
        coalesce(
            mapped_code,
            normalized_concept,
            uwash_split_text,
            normalized_text,
            raw_concept,
            raw_text
        )::text as assertion_concept_key,
        case
            when source_column in ('disease_description', 'phenotype_description')
                then coalesce(uwash_split_text, normalized_text, raw_text, raw_concept)
            else raw_concept
        end::text as concept_source,
        mapped_code,
        concept_curie,
        concept_uri_or_curie,
        concept_display,
        concept_definition,
        vocabulary_prefix,
        fhir_system,
        case source_column
            when 'hpo_present' then {{ hardcoded_concept('hpo_present_value') }}
        end::text as value_concept_source,
        null::text as value_source_text,
        raw_text,
        raw_concept,
        normalized_text,
        normalized_concept,
        token_position,
        uwash_original_text,
        uwash_split_text,
        mapping_relation,
        mapping_source_system,
        mapping_source_text,
        mapping_lookup_value
    from matched_source_values

    union all

    select
        subject.subject_gid::text as subject_id,
        subject.source_snapshot_id::text as source_snapshot_id,
        subject.source_snapshot::text as source_snapshot,
        concat('gr05_', split_part(subject.source_snapshot, '_', 2))::text as source_site,
        subject.consent_group::text as consent_group,
        'affected_status'::text as source_column,
        subject.access_policy_gid::text as access_policy_id,
        subject.study_gid::text as study_id,
        coalesce(
            limitation_metadata.concept_curie,
            nullif(trim(policy.disease_limitation_concept::text), ''),
            nullif(trim(policy.disease_limitation_source_text::text), ''),
            nullif(trim(policy.disease_limitation_source_code::text), '')
        )::text as assertion_concept_key,
        coalesce(
            nullif(trim(policy.disease_limitation_source_text::text), ''),
            nullif(trim(policy.disease_limitation_source_code::text), '')
        )::text as concept_source,
        policy.disease_limitation_concept::text as mapped_code,
        limitation_metadata.concept_curie,
        limitation_metadata.concept_uri_or_curie,
        limitation_metadata.concept_display,
        limitation_metadata.concept_definition,
        limitation_metadata.vocabulary_prefix,
        limitation_metadata.fhir_system,
        subject.affected_status_mapped_code::text as value_concept_source,
        subject.affected_status::text as value_source_text,
        policy.disease_limitation_source_text::text as raw_text,
        policy.disease_limitation_source_code::text as raw_concept,
        policy.disease_limitation_source_text::text as normalized_text,
        policy.disease_limitation_concept::text as normalized_concept,
        null::integer as token_position,
        null::text as uwash_original_text,
        null::text as uwash_split_text,
        null::text as mapping_relation,
        null::text as mapping_source_system,
        null::text as mapping_source_text,
        null::text as mapping_lookup_value
    from {{ ref('gr05_int_subject') }} as subject
    inner join {{ ref('gr05_int_access_policy') }} as policy
        on policy.access_policy_gid::text = subject.access_policy_gid::text
    left join {{ ref('gr05_int_concept_metadata') }} as limitation_metadata
        on limitation_metadata.source_concept = policy.disease_limitation_concept
    where subject.subject_id is not null
        and nullif(trim(subject.affected_status::text), '') is not null
        and coalesce(
            nullif(trim(policy.disease_limitation_concept::text), ''),
            nullif(trim(policy.disease_limitation_source_text::text), ''),
            nullif(trim(policy.disease_limitation_source_code::text), '')
        ) is not null
),
subject_assertions as (
    -- Generate an ID for every retained assertion record.
    select
        case
            when source_column in ('disease_description', 'affected_status') then
                {{ generate_md5_global_id(prefix='de', descriptor=id_descriptor) }}
            else
                {{ generate_md5_global_id(prefix='ob', descriptor=id_descriptor) }}
        end::text as assertion_id,
        subject_id,
        source_snapshot_id,
        source_snapshot,
        source_site,
        consent_group,
        source_column,
        access_policy_id,
        study_id,
        concept_source,
        mapped_code,
        concept_curie,
        concept_uri_or_curie,
        concept_display,
        concept_definition,
        vocabulary_prefix,
        fhir_system,
        value_concept_source,
        value_source_text,
        raw_text,
        raw_concept,
        normalized_text,
        normalized_concept,
        token_position,
        uwash_original_text,
        uwash_split_text,
        mapping_relation,
        mapping_source_system,
        mapping_source_text,
        mapping_lookup_value
    from subject_assertion_records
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
