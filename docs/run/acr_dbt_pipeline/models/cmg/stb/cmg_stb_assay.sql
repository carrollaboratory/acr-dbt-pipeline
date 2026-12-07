
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay__dbt_tmp"
  
    
    as (
      select distinct
    assay_gid::text as "assay_id",
    coalesce(
    sequencing_assay_concept_curie, nullif(trim(cast(sequencing_assay_mapped_code as TEXT)), ''), nullif(trim(cast(sequencing_assay as TEXT)), ''))::text as "assay_type",
    sequencing_assay::text as "assay_source",
    cast(null as text) as "activity_definition_id",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sequencing"
where sequencing_id is not null
    );
    
  