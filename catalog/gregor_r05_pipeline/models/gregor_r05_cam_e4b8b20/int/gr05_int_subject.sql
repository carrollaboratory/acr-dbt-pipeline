with base as ( -- join the base table to anvil_dataset and create gids
  select 
    s.*,
    ad.registered_identifier,
    ad.study,
    ad.consent_group,
    ad.study_gid,
    ad.access_policy_gid,
    ad.study_id_descriptor,
    ad.access_policy_id_descriptor,
    ad.snapshot_url,
    {{ generate_md5_global_id(prefix='sb', descriptor=['subject_id','consent_group']) }}::text as subject_gid,
    {{ generate_descriptor_for_analysis(prefix='sb', descriptor=['subject_id','consent_group']) }}::text as subject_id_descriptor,
    {{ generate_md5_global_id(prefix='pr', descriptor=['subject_id','consent_group']) }}::text as person_gid,
    {{ generate_descriptor_for_analysis(prefix='pr', descriptor=['subject_id','consent_group']) }}::text as person_id_descriptor
  from {{ ref("gr05_main_subject")}} s
  left join {{ ref("gr05_int_anvil_dataset")}} ad
  using(source_snapshot_id)
  ),

proband_relationship_mappings as (
  select
    {{ normalize_mapping_key('source_text') }} as proband_relationship_key,
    mapped_code as proband_relationship_mapped_code,
    concept_curie as proband_relationship_concept_curie, 
    concept_display as  proband_relationship_concept_display,
    concept_definition as  proband_relationship_concept_definition, 
    vocabulary_prefix as proband_relationship_vocabulary_prefix,
    fhir_system as proband_relationship_fhir_system,
    concept_uri_or_curie as proband_relationship_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/proband_relationship'
),
sex_mappings as (
  select
    source_text as sex,
    mapped_code as sex_mapped_code,
    concept_curie as sex_concept_curie, 
    concept_display as  sex_concept_display,
    concept_definition as  sex_concept_definition, 
    vocabulary_prefix as sex_vocabulary_prefix,
    fhir_system as sex_fhir_system,
    concept_uri_or_curie as sex_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/sex'
),
reported_race_mappings as (
  select
    source_text as reported_race,
    mapped_code as reported_race_mapped_code,
    concept_curie as reported_race_concept_curie, 
    concept_display as  reported_race_concept_display,
    concept_definition as  reported_race_concept_definition, 
    vocabulary_prefix as reported_race_vocabulary_prefix,
    fhir_system as reported_race_fhir_system,
    concept_uri_or_curie as reported_race_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/reported_race'
),
reported_ethnicity_mappings as (
  select
    source_text as reported_ethnicity,
    mapped_code as reported_ethnicity_mapped_code,
    concept_curie as reported_ethnicity_concept_curie, 
    concept_display as  reported_ethnicity_concept_display,
    concept_definition as  reported_ethnicity_concept_definition, 
    vocabulary_prefix as reported_ethnicity_vocabulary_prefix,
    fhir_system as reported_ethnicity_fhir_system,
    concept_uri_or_curie as reported_ethnicity_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/reported_ethnicity'
),
affected_status_mappings as (
  select
    source_text as affected_status,
    mapped_code as affected_status_mapped_code,
    concept_curie as affected_status_concept_curie, 
    concept_display as  affected_status_concept_display,
    concept_definition as  affected_status_concept_definition, 
    vocabulary_prefix as affected_status_vocabulary_prefix,
    fhir_system as affected_status_fhir_system,
    concept_uri_or_curie as affected_status_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/affected_status'
)

select -- join the annotations to the subject table
  *,
  'snomedct:261665006' as subject_type, -- hardcoding
  'CAMO:0000024' as subject_type,
  'NCBITaxon:9606' as organism_type,
  ROUND(CAST(age_at_enrollment AS integer) * 365.24, 0) as age_at_enrollment_days
  
from base
  left join proband_relationship_mappings
  on proband_relationship_key = {{ normalize_mapping_key('base.proband_relationship') }}
  left join sex_mappings
    using(sex)
  left join reported_race_mappings
    using(reported_race)
  left join reported_ethnicity_mappings
    using(reported_ethnicity)
  left join affected_status_mappings
    using(affected_status)

