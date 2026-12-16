with consanguinity_mappings as (

  select
    source_text as consanguinity,
    mapped_code as consanguinity_mapped_code,
    concept_curie as consanguinity_concept_curie, 
    concept_display as  consanguinity_concept_display,
    concept_definition as  consanguinity_concept_definition, 
    vocabulary_prefix as consanguinity_vocabulary_prefix,
    fhir_system as consanguinity_fhir_system,
    concept_uri_or_curie as consanguinity_concept_uri_or_curie
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'GREGoR/consanguinity'
),
family_with_mappings as (
select *
from {{ ref('gr05_main_family') }}
left join consanguinity_mappings 
using(consanguinity)
where family_id is not null
and consanguinity is not null
)

select distinct
  family_id,
  {{ generate_md5_global_id(prefix='fy', descriptor=["family_id"]) }}::text  as family_gid,
  {{ generate_descriptor_for_analysis(prefix='fy', descriptor=["family_id"]) }}::text as family_id_descriptor,
  null as "family_type",
  null as "family_description",
  consanguinity_mapped_code as "consanguinity", 
  null as "family_study_focus",
  ad.study::text as "study", -- The 'study' column is the same as the 'registered_identifier' from ad
  ad.access_policy_gid,
  ad.study_gid
from family_with_mappings
left join {{ ref('gr05_int_anvil_dataset') }} ad
  using(source_snapshot_id)