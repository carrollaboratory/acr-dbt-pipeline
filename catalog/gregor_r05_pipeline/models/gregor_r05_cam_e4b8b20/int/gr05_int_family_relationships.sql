with parents as (
    select subject_id, source_snapshot_id, maternal_id as family_member_source_id,
        {{ model_enum_concept('FamilyRelationship', 'relation', 'isBiologicalMotherOf') }} as relation_source
    from {{ ref('gr05_int_subject') }}
    where maternal_id is not null

    union

    select subject_id, source_snapshot_id, paternal_id as family_member_source_id,
        {{ model_enum_concept('FamilyRelationship', 'relation', 'isBiologicalFatherOf') }} as relation_source
    from {{ ref('gr05_int_subject') }}
    where paternal_id is not null
),
proband_relationships as (
    select
        proband.subject_id,
        proband.source_snapshot_id,
        member.subject_id as family_member_source_id,
        coalesce(
            nullif(trim(member.proband_relationship_mapped_code), ''),
            nullif(trim(member.proband_relationship), '')
        ) as relation_source
    from {{ ref('gr05_int_subject') }} as proband
    inner join {{ ref('gr05_int_subject') }} as member
        on member.family_id = proband.family_id
        and member.source_snapshot_id = proband.source_snapshot_id
        and member.subject_id <> proband.subject_id
    where proband.proband_relationship = 'Self'
        and member.proband_relationship <> 'Self'
),
relationships as (
    select * from parents
    union
    select * from proband_relationships
)
select distinct
    {{ generate_md5_global_id(prefix='fr', descriptor=['p.family_member_source_id', 'p.relation_source', 'p.subject_id', 'c.consent_group']) }}::text as family_relationship_gid,
    {{ generate_descriptor_for_analysis(prefix='fr', descriptor=['p.family_member_source_id', 'p.relation_source', 'p.subject_id', 'c.consent_group']) }}::text as family_relationship_descriptor,
    par.subject_gid as subject_gid_1, -- harmonizes to family_member_id(the relationship subject)
    p.relation_source::text as relation_source,
    metadata.concept_curie as relation_concept_curie,
    metadata.concept_display as relation_concept_display,
    metadata.concept_definition as relation_concept_definition,
    metadata.vocabulary_prefix as relation_vocabulary_prefix,
    metadata.fhir_system as relation_fhir_system,
    c.subject_gid as subject_gid_2, -- harmonizes to subject_id(the relationship object)
    c.access_policy_gid,
    c.study_gid
from relationships p
inner join {{ ref('gr05_int_subject') }} c
    on c.subject_id = p.subject_id
    and c.source_snapshot_id = p.source_snapshot_id
inner join {{ ref('gr05_int_subject') }} par
    on par.subject_id = p.family_member_source_id
    and par.source_snapshot_id = p.source_snapshot_id
left join {{ ref('gr05_int_concept_metadata') }} as metadata
    on metadata.source_concept = p.relation_source
