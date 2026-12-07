
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sample__dbt_tmp"
  
    
    as (
      with base as (
select
  sa."datarepo_row_id",
  sa."sample_id",
  sa."crai",
  sa."cram",
  sa."subject_id",
  sa."sample_source",
  sa."ingest_provenance",
  sa."source_snapshot",
  sa."source_snapshot_id",
  sa."participant_id",
  sa."participant_id_2",
  sa."bam",
  s."subject_gid",
  s."subject_id_descriptor",
  s."person_gid",
  s."person_id_descriptor",
  ad."study",
  ad."study_gid",
  ad."study_id_descriptor",
  ad."access_policy_gid",
  ad."access_policy_descriptor",
  ad."consent_group",
  -- most snapshots record sequencing_center on sample; uwash_ds_bdis records it on subject
  coalesce(sa."sequencing_center", s."subject_sequencing_center") as sequencing_center,
  'sa' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(sa.subject_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(sa.sample_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(ad.consent_group as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as sample_gid,
  'subject_id|sample_id|consent_group:sa-[' || coalesce(nullif(replace(regexp_replace(trim(cast(sa.subject_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(sa.sample_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(ad.consent_group as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || ']'::text as sample_id_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_sample" sa
left join (
select distinct
  subject_id,
  source_snapshot_id,
  subject_gid,
  subject_id_descriptor,
  person_gid,
  person_id_descriptor,
  sequencing_center as subject_sequencing_center
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject" ) s
using (subject_id, source_snapshot_id)
left join "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_anvil_dataset" ad
  on sa.source_snapshot_id = ad.source_snapshot_id
),
sample_source_mappings as (
  select 
  source_text::text as sample_source,
  mapped_code::text as sample_source_mapped_code,
  concept_curie as sample_source_concept_curie,
  concept_uri_or_curie as sample_source_concept_uri_or_curie,
  concept_display as sample_source_concept_display,
  concept_definition as sample_source_concept_definition,
  vocabulary_prefix as sample_source_vocabulary_prefix,
  fhir_system as sample_source_fhir_system
  from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_mapdragon_annotations"
  where source_system = 'https://anvilproject.org//sample_source'
  )
  
select -- join the annotations
  base.*,
  sample_source_mapped_code,
  sample_source_concept_curie,
  sample_source_concept_uri_or_curie,
  sample_source_concept_display,
  sample_source_concept_definition,
  sample_source_vocabulary_prefix,
  sample_source_fhir_system
from base
left join sample_source_mappings
  on sample_source_mappings.sample_source = coalesce(base.sample_source, 'NA NULL')
    );
    
  