-- Get descriptor examples and their global IDs from the CMG intermediate tables.



select
  'cmg_int_family' as descriptor_source_table,
  family_gid,
  family_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_family"
union all by name

select
  'cmg_int_anvil_dataset' as descriptor_source_table,
  dataset_gid,
  dataset_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_anvil_dataset"
union all by name

select
  'cmg_int_access_policy' as descriptor_source_table,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy"
union all by name

select
  'cmg_int_study' as descriptor_source_table,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_study"
union all by name

select
  'cmg_int_subject' as descriptor_source_table,
  subject_gid,
  subject_id_descriptor,
  person_gid,
  person_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
union all by name

select
  'cmg_int_sample' as descriptor_source_table,
  sample_gid,
  sample_id_descriptor,
  subject_gid,
  subject_id_descriptor,
  person_gid,
  person_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sample"
union all by name

select
  'cmg_int_sequencing' as descriptor_source_table,
  assay_gid,
  assay_id_descriptor,
  sample_gid,
  sample_id_descriptor,
  subject_gid,
  subject_id_descriptor,
  person_gid,
  person_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sequencing"
union all by name

select
  'cmg_int_file_inventory' as descriptor_source_table,
  file_gid,
  file_id_descriptor,
  assay_gid,
  assay_id_descriptor,
  sample_gid,
  sample_id_descriptor,
  subject_gid,
  subject_id_descriptor,
  person_gid,
  person_id_descriptor,
  study_gid,
  study_id_descriptor,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_file_inventory"
union all by name

select
  'cmg_int_publication' as descriptor_source_table,
  publication_gid,
  publication_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_publication"
union all by name

select
  'cmg_int_investigator' as descriptor_source_table,
  investigator_gid,
  investigator_descriptor
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_investigator"

